From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tdfgo: init at git commit 9f0b3325eed3
Date: Sun, 28 Aug 2022 21:55:11 +0000
Message-ID: <188351.rc956786548@nixpkgs.nixlore.dev>
In-Reply-To: <188351.patch.3ac596354ea8@nixpkgs.nixlore.dev>
References: <188351@nixpkgs.nixlore.dev> <188351.patch.3ac596354ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188351#discussion_r956786548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tdfgo/default.nix b/pkgs/tools/misc/tdfgo/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "TheDraw font parser and console text renderer.";
> +    longDescription = "Supports more fonts than `tdfiglet`, and packs more features.";
> +    homepage = "https://github.com/digitallyserviced/tdfgo";
> +    license = licenses.cc0;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [crinklywrappr];

```suggestion
    maintainers = with maintainers; [ crinklywrappr ];
```
