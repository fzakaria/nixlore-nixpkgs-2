From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: unstable-2022-06-30 -> 1.3-beta2
Date: Sat, 08 Apr 2023 18:48:01 +0000
Message-ID: <225261.rc1161145195@nixpkgs.nixlore.dev>
In-Reply-To: <225261.patch.dae0393b4b22@nixpkgs.nixlore.dev>
References: <225261@nixpkgs.nixlore.dev> <225261.patch.dae0393b4b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225261#discussion_r1161145195
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tenacity/default.nix b/pkgs/applications/audio/tenacity/default.nix
> @@ -49,32 +49,27 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "tenacity";
> -  version = "unstable-2022-06-30";
> +  version = "v1.3-beta2";

```suggestion
  version = "1.3-beta2";
```

Please remember to replace `v1.3-beta2` with `1.3-beta2` in your commit message as well :)
