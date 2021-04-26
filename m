From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Mon, 26 Apr 2021 06:03:26 +0000
Message-ID: <120297.c826530681@nixpkgs.nixlore.dev>
In-Reply-To: <120297@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#issuecomment-826530681
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides that there are packages that include security warnings that need to be skipped explicitly with a flag (see knownVulnerabilities in pkgs/development/libraries/openssl/default.nix)

I recommend adding

```nix
meta.knownVulnerabilities = [ "Support for Unifi Video ended in 2020." ];
```

to the derivation
