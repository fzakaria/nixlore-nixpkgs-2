From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: init at 0.3.4
Date: Thu, 06 Apr 2023 07:47:35 +0000
Message-ID: <221863.rc1159410929@nixpkgs.nixlore.dev>
In-Reply-To: <221863.rc1159144653@nixpkgs.nixlore.dev>
References: <221863@nixpkgs.nixlore.dev> <221863.rc1159144653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221863#discussion_r1159410929
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zrok-bin/default.nix b/pkgs/tools/networking/zrok-bin/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.apsl20;
> +  };
> +
> +  src = fetchzip {
> +    name = "zrok";
> +    url = "https://github.com/openziti/zrok/releases/download/v${version}/zrok_${version}_linux_amd64.tar.gz";

Yeah, that's the part I would love mentorship on. The Go part seems to work fine, but the npm part is tricky for me. I'm not at home in that universe.
