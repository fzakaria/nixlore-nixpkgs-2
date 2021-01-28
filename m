From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync-v3: init at 3.2.4.40856
Date: Thu, 28 Jan 2021 01:57:15 +0000
Message-ID: <107478.rc565767716@nixpkgs.nixlore.dev>
In-Reply-To: <107478.rc548911592@nixpkgs.nixlore.dev>
References: <107478@nixpkgs.nixlore.dev> <107478.rc548911592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107478#discussion_r565767716
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24022,6 +24022,8 @@ in
>  
>    insync = callPackage ../applications/networking/insync { };
>  
> +  insync-v3 = libsForQt5.callPackage ../applications/networking/insync/v3.nix { };

Great idea, done.
