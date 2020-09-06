From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p3x-onenote: init at 2020.10.111
Date: Sun, 06 Sep 2020 14:35:23 +0000
Message-ID: <97055.rc484077707@nixpkgs.nixlore.dev>
In-Reply-To: <97055.patch.6f2086a2fd14@nixpkgs.nixlore.dev>
References: <97055@nixpkgs.nixlore.dev> <97055.patch.6f2086a2fd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97055#discussion_r484077707
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6056,6 +6056,8 @@ in
>  
>    p2pvc = callPackage ../applications/video/p2pvc {};
>  
> +  p3x-onenote = callPackage ../applications/office/p3x-onenote {};

nit, attr set should have a space
```suggestion
  p3x-onenote = callPackage ../applications/office/p3x-onenote { };
```
