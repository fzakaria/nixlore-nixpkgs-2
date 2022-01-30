From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at unstable-2022-01-29
Date: Sun, 30 Jan 2022 01:01:20 +0000
Message-ID: <123954.rc795111247@nixpkgs.nixlore.dev>
In-Reply-To: <123954.rc795106482@nixpkgs.nixlore.dev>
References: <123954@nixpkgs.nixlore.dev> <123954.rc795106482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123954#discussion_r795111247
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      install -vDm 644 $so_file -t "$out/lib/lxvst"
> +    done;
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Handsewn bespoke linuxvst plugins";
> +    homepage = "http://www.airwindows.com/airwindows-linux/";

Done.
