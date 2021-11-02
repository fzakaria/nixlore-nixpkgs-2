From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapmaker-luban: init at 4.0.3
Date: Tue, 02 Nov 2021 19:12:05 +0000
Message-ID: <144156.rc741391305@nixpkgs.nixlore.dev>
In-Reply-To: <144156.patch.74551fd199c4@nixpkgs.nixlore.dev>
References: <144156@nixpkgs.nixlore.dev> <144156.patch.74551fd199c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144156#discussion_r741391305
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27989,6 +27989,16 @@ with pkgs;
> [...]
>    prusa-slicer = callPackage ../applications/misc/prusa-slicer { };
>  
> +  snapmaker-luban = callPackage ../applications/misc/snapmaker-luban {
> +    branch = "stable";
> +    inherit pkgs;
> +  };
> +
> +  snapmaker-luban-latest = callPackage ../applications/misc/snapmaker-luban {

nixpkgs generally doesn't package beta software unless the original release is really old. Also when it's beta it must be tagged as either unstable or beta, not latest
