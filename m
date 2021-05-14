From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telfhash: add support for new TLSH hash format, which has been the default since TLSH 4.0.0. Deprecate support for the old format.
Date: Fri, 14 May 2021 16:43:07 +0000
Message-ID: <122746.rc632659385@nixpkgs.nixlore.dev>
In-Reply-To: <122746.rc632651824@nixpkgs.nixlore.dev>
References: <122746@nixpkgs.nixlore.dev> <122746.rc632651824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122746#discussion_r632659385
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telfhash/default.nix b/pkgs/development/python-modules/telfhash/default.nix
> @@ -17,6 +17,8 @@ buildPythonPackage {
>      sha256 = "jNu6qm8Q/UyJVaCqwFOPX02xAR5DwvCK3PaH6Fvmakk=";
>    };
>  
> +  patches = [ ./telfhash-new-tlsh-hash.patch ];

Yes. To be more specific, the "grouping" feature is broken for both the old and new format hash. The patches in this PR fix it for the new format hash.
