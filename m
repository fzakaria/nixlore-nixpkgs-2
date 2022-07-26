From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: build with Python 3.9
Date: Tue, 26 Jul 2022 06:02:00 +0000
Message-ID: <182858.c1195041345@nixpkgs.nixlore.dev>
In-Reply-To: <182858@nixpkgs.nixlore.dev>
References: <182858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182858#issuecomment-1195041345
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be

``` nix
disabled = pythonAtLeast "3.10";
```
