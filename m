From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abseil-cpp: 20200923.3 -> 20210324.1
Date: Sat, 22 May 2021 14:42:24 +0000
Message-ID: <124030.rc637412037@nixpkgs.nixlore.dev>
In-Reply-To: <124030.patch.fc4f549d394b@nixpkgs.nixlore.dev>
References: <124030@nixpkgs.nixlore.dev> <124030.patch.fc4f549d394b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124030#discussion_r637412037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/default.nix b/pkgs/development/libraries/abseil-cpp/default.nix
> @@ -2,15 +2,21 @@
> [...]
> -    sha256 = "1p4djhm1f011ficbjjxx3n8428p8481p20j4glpaawnpsi362hkl";
> +    sha256 = "16w63brfwgiayiyhvawsnr14xyy5hpp68k8fj0z6yk0bjzw6jvjw";
>    };
>  
> +  patches = [
> +    # Use CMAKE_INSTALL_FULL_{LIBDIR,INCLUDEDIR}
> +    # https://github.com/abseil/abseil-cpp/pull/963
> +    ./cmake-full-dirs.patch

Can we fetch the patch instead?
