From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet-nova: init at unstable-2023-04-02
Date: Sat, 08 Apr 2023 15:20:28 +0000
Message-ID: <225161.rc1161124275@nixpkgs.nixlore.dev>
In-Reply-To: <225161.patch.6a8865ef3ea7@nixpkgs.nixlore.dev>
References: <225161@nixpkgs.nixlore.dev> <225161.patch.6a8865ef3ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225161#discussion_r1161124275
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sweet-nova/default.nix b/pkgs/data/themes/sweet-nova/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  passthru.updateScript = gitUpdater {};
> +
> +  meta = with lib; {
> +    description = "A dark and colorful, blurry theme for the KDE Plasma desktop";
> +    homepage = "https://github.com/EliverLara/Sweet";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.all;
> +    maintainers = [maintainers.dr460nf1r3];

```suggestion
    maintainers = [ maintainers.dr460nf1r3 ];
    platforms = platforms.all;
```

Because alphabetical order is nicer.
