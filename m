From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saw-tools: update license
Date: Wed, 27 Jan 2021 10:25:57 +0000
Message-ID: <110920.rc565193709@nixpkgs.nixlore.dev>
In-Reply-To: <110920.patch.097ef23521a6@nixpkgs.nixlore.dev>
References: <110920@nixpkgs.nixlore.dev> <110920.patch.097ef23521a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110920#discussion_r565193709
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/saw-tools/default.nix b/pkgs/applications/science/logic/saw-tools/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation {
>    meta = {
>      description = "Tools for software verification and analysis";
>      homepage    = "https://saw.galois.com";
> -    license     = lib.licenses.unfreeRedistributable;
> +    license     = licenses.bsd3;

```suggestion
    license     = lib.licenses.bsd3;
```

`licenses` is not in scope, thus causing an error.
