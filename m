From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contour: init at 0.1.1
Date: Fri, 25 Jun 2021 17:13:02 +0000
Message-ID: <128101.rc658918154@nixpkgs.nixlore.dev>
In-Reply-To: <128101.patch.cec16bcaa3ea@nixpkgs.nixlore.dev>
References: <128101@nixpkgs.nixlore.dev> <128101.patch.cec16bcaa3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128101#discussion_r658918154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/contour/default.nix b/pkgs/applications/terminal-emulators/contour/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Modern C++ Terminal Emulator";
> +    homepage = "https://github.com/christianparpart/contour";
> +    changelog = "https://github.com/christianparpart/contour/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ fortuneteller2k ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
