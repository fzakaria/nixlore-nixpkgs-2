From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: init at 2.07
Date: Thu, 05 Nov 2020 17:28:52 +0000
Message-ID: <102939.rc518228340@nixpkgs.nixlore.dev>
In-Reply-To: <102939.patch.aec3bd0bcb79@nixpkgs.nixlore.dev>
References: <102939@nixpkgs.nixlore.dev> <102939.patch.aec3bd0bcb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102939#discussion_r518228340
X-GitHub-Login: SuperSandro2000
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

I am not 100% sure here but I think this defaults to the platforms go supports and should only be changed if not all of those are supported.
