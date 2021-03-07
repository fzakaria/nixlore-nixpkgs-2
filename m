From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nethoscope: init at 0.1.1
Date: Sun, 07 Mar 2021 15:34:57 +0000
Message-ID: <115325.rc589047112@nixpkgs.nixlore.dev>
In-Reply-To: <115325.patch.ce56f53d3272@nixpkgs.nixlore.dev>
References: <115325@nixpkgs.nixlore.dev> <115325.patch.ce56f53d3272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115325#discussion_r589047112
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nethoscope/default.nix b/pkgs/tools/networking/nethoscope/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    longDescription = ''
> +      Employ your built-in wetware pattern recognition and
> +      signal processing facilities to understand your network traffic.
> +    '';
> +    homepage = "https://github.com/vvilhonen/nethoscope";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ _0x4A6F ];
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.linux;
```
Failed to build on darwin because of `alsaLib` dependency.
