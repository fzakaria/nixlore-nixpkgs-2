From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openssl mingw fix
Date: Sun, 10 Jan 2021 20:56:00 +0000
Message-ID: <108170.rc554621614@nixpkgs.nixlore.dev>
In-Reply-To: <108170.patch.dc9694c78eb3@nixpkgs.nixlore.dev>
References: <108170@nixpkgs.nixlore.dev> <108170.patch.dc9694c78eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108170#discussion_r554621614
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -157,6 +157,8 @@ in {
>         else ./1.0.2/use-etc-ssl-certs.patch)
>      ];
>      extraMeta.knownVulnerabilities = [ "Support for OpenSSL 1.0.2 ended with 2019." ];
> +
> +    inherit buildPackages;

```suggestion
```
