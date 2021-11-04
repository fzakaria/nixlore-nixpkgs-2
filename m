From: "brecert" <brecert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textpieces: init at 2.3.3
Date: Thu, 04 Nov 2021 19:36:52 +0000
Message-ID: <144574.rc743146663@nixpkgs.nixlore.dev>
In-Reply-To: <144574.rc742533174@nixpkgs.nixlore.dev>
References: <144574@nixpkgs.nixlore.dev> <144574.rc742533174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144574#discussion_r743146663
X-GitHub-Login: brecert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9883,6 +9883,8 @@ with pkgs;
>  
>    textadept11 = callPackage ../applications/editors/textadept/11 { };
>  
> +  textpieces = callPackage ../applications/misc/textpieces { };

Is the suggestion here to remove the indentation intentional?
