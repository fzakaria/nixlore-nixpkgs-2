From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 13:12:00 +0000
Message-ID: <136095.c907789447@nixpkgs.nixlore.dev>
In-Reply-To: <136095@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#issuecomment-907789447
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic evaluation CI fails with
```
error: while querying the derivation named 'lite-xl-2.0.1':
while evaluating the attribute 'buildInputs' of the derivation 'lite-xl-2.0.1' at /nix/store/rs113mxg0gsv54mfsj7nrdkv28ncsg6d-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'text' of the derivation 'build' at /nix/store/rs113mxg0gsv54mfsj7nrdkv28ncsg6d-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
creating directory '/homeless-shelter': Permission denied
builder for '/nix/store/zbki07gmd54ixcimwjn683igl6jqmhs8-nixpkgs-release-checks.drv' failed with exit code 1
error: build of '/nix/store/zbki07gmd54ixcimwjn683igl6jqmhs8-nixpkgs-release-checks.drv' failed
```
and I have no idea why.
