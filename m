From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ydotool: 0.1.8 -> 2021-01-20
Date: Sat, 03 Apr 2021 14:12:50 +0000
Message-ID: <118364.rc606669360@nixpkgs.nixlore.dev>
In-Reply-To: <118364.rc606513889@nixpkgs.nixlore.dev>
References: <118364@nixpkgs.nixlore.dev> <118364.rc606513889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118364#discussion_r606669360
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6096,6 +6096,7 @@ in
>  
>    ispell = callPackage ../tools/text/ispell {};
>  
> +  iodash = callPackage ../development/libraries/iodash { };

Correct me if I'm wrong, but I think this is the fitting category sorted alphabetically, iodash is a native library.
