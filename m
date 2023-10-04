From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catatonit: 0.1.7 -> 0.2.0
Date: Wed, 04 Oct 2023 11:54:54 +0000
Message-ID: <258952.rc1345671594@nixpkgs.nixlore.dev>
In-Reply-To: <258952.patch.6a62df5a8f02@nixpkgs.nixlore.dev>
References: <258952@nixpkgs.nixlore.dev> <258952.patch.6a62df5a8f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258952#discussion_r1345671594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/catatonit/default.nix b/pkgs/applications/virtualization/catatonit/default.nix
> @@ -2,25 +2,15 @@
> [...]
> -    sha256 = "sha256-jX4fYC/rpfd3ro2UZ6OEu4kU5wpusOwmEVPWEjxwlW4=";
> +    sha256 = "sha256-AqJURf4OrPHfTm5joA3oPXH4McE1k0ouvDXAF3jiwgk=";
>    };
>  
> -  patches = [
> -    # Pull the fix pending upstream inclusion to support automake-1.16.5:
> -    #  https://github.com/openSUSE/catatonit/pull/18
> -    (fetchpatch {

You forgot to remove the unused fetchpatch from inputs. :)
