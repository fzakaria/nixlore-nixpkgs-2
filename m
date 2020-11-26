From: "brhoades" <brhoades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytt: init at 0.30.0
Date: Thu, 26 Nov 2020 23:00:01 +0000
Message-ID: <105071.rc531247731@nixpkgs.nixlore.dev>
In-Reply-To: <105071.rc531235086@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev> <105071.rc531235086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071#discussion_r531247731
X-GitHub-Login: brhoades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28655,4 +28655,5 @@ in
>  
>    psftools = callPackage ../os-specific/linux/psftools {};
>  
> +  ytt = callPackage ../development/tools/ytt {};

Didn't see the sections on the file, but I now see the file-based sorting. thanks.
