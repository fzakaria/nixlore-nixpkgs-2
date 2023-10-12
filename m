From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.stdpp: 1.8 -> 1.9, coqPackages.iris: 4.0 -> 4.1
Date: Thu, 12 Oct 2023 13:30:06 +0000
Message-ID: <260683.rc1356829784@nixpkgs.nixlore.dev>
In-Reply-To: <260683.patch.5ba521bd092a@nixpkgs.nixlore.dev>
References: <260683@nixpkgs.nixlore.dev> <260683.patch.5ba521bd092a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260683#discussion_r1356829784
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/iris/default.nix b/pkgs/development/coq-modules/iris/default.nix
> @@ -6,11 +6,13 @@ mkCoqDerivation rec {
>    owner = "iris";
>    inherit version;
>    defaultVersion = with lib.versions; lib.switch coq.coq-version [
> +    { case = range "8.17" "8.18"; out = "4.1.0"; }

```suggestion
    { case = range "8.15" "8.18"; out = "4.1.0"; }
```

(same below)
