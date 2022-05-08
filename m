From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Sun, 08 May 2022 15:12:01 +0000
Message-ID: <171862.rc867505356@nixpkgs.nixlore.dev>
In-Reply-To: <171862.rc867488829@nixpkgs.nixlore.dev>
References: <171862@nixpkgs.nixlore.dev> <171862.rc867488829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171862#discussion_r867505356
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    addAutoPatchelfSearchPath "$out/lib"
> +  '';
> +
> +  dontBuild = true;

Removed these lines and there seems to be no issues so far
