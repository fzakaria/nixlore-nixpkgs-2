From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCrate: fix registryDl
Date: Sun, 28 May 2023 17:34:30 +0000
Message-ID: <234649.rc1208610627@nixpkgs.nixlore.dev>
In-Reply-To: <234649.patch.d456b861b84a@nixpkgs.nixlore.dev>
References: <234649@nixpkgs.nixlore.dev> <234649.patch.d456b861b84a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234649#discussion_r1208610627
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchcrate.nix b/pkgs/build-support/rust/fetchcrate.nix
> @@ -17,4 +17,4 @@ assert pname == null || pname == crateName;
>    url = "${registryDl}/${crateName}/${version}/download";
>  } // lib.optionalAttrs unpack {
>    extension = "tar.gz";
> -} // removeAttrs args [ "crateName" "pname" "version" "unpack" ])
> +} // removeAttrs args [ "crateName" "pname" "registryDl" "version" "unpack" ])

I assume you wanted to add it alphabetically, but keep the last one unordered?
