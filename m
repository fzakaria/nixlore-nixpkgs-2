From: "Jared-Prime" <Jared-Prime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcher: 1.7.9 -> 1.18.4
Date: Tue, 13 Jun 2023 20:38:00 +0000
Message-ID: <237626.rc1228671782@nixpkgs.nixlore.dev>
In-Reply-To: <237626@nixpkgs.nixlore.dev>
References: <237626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237626#discussion_r1228671782
X-GitHub-Login: Jared-Prime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/etcher/1_18.nix b/pkgs/tools/misc/etcher/1_18.nix
> @@ -0,0 +1,82 @@
> [...]
> +    description = "Flash OS images to SD cards and USB drives, safely and easily";
> +    homepage = "https://etcher.io/";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.shou maintainers.jared-davis ];
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +  };
> +}

the majority of this file is copied from @Shou earlier version
