From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate-libcds: init at 1.0.0
Date: Tue, 09 Nov 2021 17:22:45 +0000
Message-ID: <145157.rc745844711@nixpkgs.nixlore.dev>
In-Reply-To: <145157.patch.37e6fd602685@nixpkgs.nixlore.dev>
References: <145157@nixpkgs.nixlore.dev> <145157.patch.37e6fd602685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145157#discussion_r745844711
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stargate-libcds/default.nix b/pkgs/development/libraries/stargate-libcds/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "C data structure library";
> +    homepage = "https://github.com/stargateaudio/libcds";
> +    maintainers = with maintainers; [ yuu ];
> +    license = licenses.lgpl3Only;
> +    platforms = platforms.linux;

oops, it doesn't build on aarch64-linux either
```suggestion
    platforms = [ "x86_64-linux" ];
```
