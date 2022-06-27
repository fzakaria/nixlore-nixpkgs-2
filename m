From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] A new section for file managers
Date: Mon, 27 Jun 2022 11:05:04 +0000
Message-ID: <179279.rc907260206@nixpkgs.nixlore.dev>
In-Reply-To: <179279.patch.2f5e9730c0d4@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev> <179279.patch.2f5e9730c0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279#discussion_r907260206
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25344,6 +25301,51 @@ with pkgs;
>  
>    appvm = callPackage ../applications/virtualization/appvm { };
>  
> +  ### APPLICATIONS/FILE-MANAGERS

This place feels weird to me.  Why not put this list just before the next section?
