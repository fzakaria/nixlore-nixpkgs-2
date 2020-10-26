From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngt: 1.8.4 -> 1.12.3-alpha
Date: Mon, 26 Oct 2020 23:29:34 +0000
Message-ID: <101790.c716880591@nixpkgs.nixlore.dev>
In-Reply-To: <101790@nixpkgs.nixlore.dev>
References: <101790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101790#issuecomment-716880591
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 i have some notes with this addition:
```
buildInputs = [ openmpi ];
NIX_ENFORCE_NO_NATIVE = false;
```
The NIX var may not be needed. Can you test something like that out?
