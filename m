From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: fixup, older npm + disable stripDebug
Date: Mon, 10 Apr 2023 10:20:43 +0000
Message-ID: <220246.c1501650139@nixpkgs.nixlore.dev>
In-Reply-To: <220246@nixpkgs.nixlore.dev>
References: <220246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220246#issuecomment-1501650139
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out an other issue that was preventing plausible from starting, its related to https://github.com/NixOS/nixpkgs/pull/191237

nixosTest.plausible passes now
