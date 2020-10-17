From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Sat, 17 Oct 2020 22:18:54 +0000
Message-ID: <100861.c711087273@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-711087273
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can replicate this - I don't understand why #100056 worked when I tested it whereas now it does not and calling Mathematica using `USE_WOLFRAM_LD_LIBRARY_PATH=1 mathematica` appears to work. Anyone have suggestions?
