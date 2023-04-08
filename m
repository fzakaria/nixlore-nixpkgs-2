From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lssecret: init at `722013dc`
Date: Sat, 08 Apr 2023 01:01:54 +0000
Message-ID: <202089.rc1161039101@nixpkgs.nixlore.dev>
In-Reply-To: <202089.patch.9af54d06f85f@nixpkgs.nixlore.dev>
References: <202089@nixpkgs.nixlore.dev> <202089.patch.9af54d06f85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202089#discussion_r1161039101
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lssecret/default.nix b/pkgs/misc/lssecret/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchFromGitLab
> +, pkg-config
> +, libsecret
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "lssecret";
> +  version = "unstable-2022-12-2";

```suggestion
  version = "unstable-2022-12-02";
```
