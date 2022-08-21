From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuifeed: init at 0.2.1
Date: Sun, 21 Aug 2022 18:52:31 +0000
Message-ID: <187599.rc950886159@nixpkgs.nixlore.dev>
In-Reply-To: <187599.rc950879949@nixpkgs.nixlore.dev>
References: <187599@nixpkgs.nixlore.dev> <187599.rc950879949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187599#discussion_r950886159
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11591,6 +11591,10 @@ with pkgs;
>  
>    tuir = callPackage ../applications/misc/tuir { };
>  
> +  tuifeed = callPackage ../applications/networking/feedreaders/tuifeed {
> +    inherit (darwin.appkle_sdk.frameworks) Security;

I'm all thumbs today, sorry.
