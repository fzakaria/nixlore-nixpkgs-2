From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Sat, 18 Sep 2021 10:40:21 +0000
Message-ID: <136513.rc711572727@nixpkgs.nixlore.dev>
In-Reply-To: <136513.patch.2fe87635b523@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev> <136513.patch.2fe87635b523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r711572727
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2546,6 +2546,8 @@ in {
>  
>    fido2 = callPackage ../development/python-modules/fido2 { };
>  
> +  file_read_backwards = callPackage ../development/python-modules/file_read_backwards { };

I think you should also use `file-read-backwards` here. Also maybe rename the filename (it's always nice if the name of the file matches the attr name).
