From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.alectryon: patch to fix permission issues
Date: Fri, 20 Aug 2021 19:56:42 +0000
Message-ID: <134529.rc693186983@nixpkgs.nixlore.dev>
In-Reply-To: <134529.patch.048b7f5258a2@nixpkgs.nixlore.dev>
References: <134529@nixpkgs.nixlore.dev> <134529.patch.048b7f5258a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134529#discussion_r693186983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alectryon/default.nix b/pkgs/development/python-modules/alectryon/default.nix
> @@ -10,6 +11,11 @@ buildPythonPackage rec {
>      sha256 = "sha256:0mca25jv917myb4n91ccpl5fz058aiqsn8cniflwfw5pp6lqnfg7";
>    };
>  
> +  patches = [ (fetchpatch {
> +    url = "github.com/cpitclaudel/alectryon/commit/c779def3fa268e703d4e0ff8ae0b2981e194b269.patch";
> +    sha256 = "sha256:0xsz56ibq8xj7gg530pfm1jmxbxw4r6v8xvzj5k1wdry83srqi65";
> +  } ) ];

```suggestion
  patches = [
    (fetchpatch {
      url = "https://github.com/cpitclaudel/alectryon/commit/c779def3fa268e703d4e0ff8ae0b2981e194b269.patch";
      sha256 = "0xsz56ibq8xj7gg530pfm1jmxbxw4r6v8xvzj5k1wdry83srqi65";
     })
   ];
```
