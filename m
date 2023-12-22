From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Fri, 22 Dec 2023 15:08:52 +0000
Message-ID: <224881.rc1435146387@nixpkgs.nixlore.dev>
In-Reply-To: <224881.patch.8edfe2a99ac9@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.patch.8edfe2a99ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1435146387
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole-web/package.nix b/pkgs/by-name/pi/pihole-web/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p $out/share/doc/$name/
> +    cp README.md $out/share/doc/$name/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = ''

```suggestion
    longDescription = ''
```

And provide a short `description` in only one line.
