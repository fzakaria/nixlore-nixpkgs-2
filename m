From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: init at 1.5.5
Date: Mon, 10 Jul 2023 09:36:47 +0000
Message-ID: <242616.rc1257988403@nixpkgs.nixlore.dev>
In-Reply-To: <242616.rc1257963238@nixpkgs.nixlore.dev>
References: <242616@nixpkgs.nixlore.dev> <242616.rc1257963238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242616#discussion_r1257988403
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33846,6 +33846,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Foundation DiskArbitration;
>    };
>  
> +  vital = callPackage ../applications/audio/vital { };

oops!
