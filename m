From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Tue, 20 Jul 2021 15:40:40 +0000
Message-ID: <130105.rc673240716@nixpkgs.nixlore.dev>
In-Reply-To: <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r673240716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    ln -s "${desktopItem}/share/applications" $out/share/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Peer-to-peer ephemeral public communities";
> +    homepage = "https://getaether.net/";
> +    downloadPage = "https://getaether.net/download/";
> +    license = licenses.agpl3;

```suggestion
    license = licenses.agpl3Only;
```

You don't need to ask upstream about this. If there is no mention of ``or later`` outside of the standard license text it is only.
