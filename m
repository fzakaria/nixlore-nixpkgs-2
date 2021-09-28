From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv2: don't build unfree libraries by default
Date: Tue, 28 Sep 2021 07:33:24 +0000
Message-ID: <139631.c928932816@nixpkgs.nixlore.dev>
In-Reply-To: <139631@nixpkgs.nixlore.dev>
References: <139631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139631#issuecomment-928932816
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If Mathematica is currently broken anyway, I think I'd like to go ahead with this without waiting, and then you could add `enableUnfree` to Mathematica's opencv2 input if it turns out to be required when you're doing your other fixes.  I think it's important that we fix license problems like this ASAP in case we e.g. are not permitted to distribute the result through Hydra.  Does that sound okay to you?
