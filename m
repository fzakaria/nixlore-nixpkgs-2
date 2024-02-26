From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quiet: init at 2.3.2
Date: Mon, 26 Feb 2024 20:36:19 +0000
Message-ID: <254839.rc1503267270@nixpkgs.nixlore.dev>
In-Reply-To: <254839.patch.923e00d5df2d@nixpkgs.nixlore.dev>
References: <254839@nixpkgs.nixlore.dev> <254839.patch.923e00d5df2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254839#discussion_r1503267270
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    mv $out/bin/quiet-${version} $out/bin/${pname}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A private, p2p alternative to Slack and Discord built on Tor & IPFS";
> +    homepage = "https://github.com/TryQuiet/quiet";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ kashw2 ];

```suggestion
    maintainers = with lib.maintainers; [ kashw2 ];
```
