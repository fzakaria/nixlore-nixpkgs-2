From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Mon, 19 Oct 2020 18:17:33 +0000
Message-ID: <100861.c712355983@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-712355983
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari I don't have an exact explanation for this, but if `readlink -f $(which mathematica)` is not a bash script that sets that environment variable prior to executing `.mathematica-wrapped` then it's not up to date. 

Edit: If anyone experiencing this can confirm that I'm correct then it would be worth tracking down why this is the case. Otherwise I'm back to being at a loss as to what's going on and can also no longer reproduce the issue.
