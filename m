From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: init at 2.07
Date: Thu, 05 Nov 2020 19:20:53 +0000
Message-ID: <102939.rc518303800@nixpkgs.nixlore.dev>
In-Reply-To: <102939.rc518228340@nixpkgs.nixlore.dev>
References: <102939@nixpkgs.nixlore.dev> <102939.rc518228340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102939#discussion_r518303800
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seaweedfs/default.nix b/pkgs/applications/networking/seaweedfs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  subPackages = [ "weed" ];
> +
> +  meta = with lib; {
> +    description = "Simple and highly scalable distributed file system";
> +    homepage = "https://github.com/chrislusf/seaweedfs";
> +    license = licenses.asl20;
> +    platforms = platforms.linux ++ platforms.darwin;

looks like you're right (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L244), removed
