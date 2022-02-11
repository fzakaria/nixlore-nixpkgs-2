From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: init at 0.5.6
Date: Fri, 11 Feb 2022 09:56:08 +0000
Message-ID: <158229.rc804500839@nixpkgs.nixlore.dev>
In-Reply-To: <158229.patch.8bb64ffa11af@nixpkgs.nixlore.dev>
References: <158229@nixpkgs.nixlore.dev> <158229.patch.8bb64ffa11af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158229#discussion_r804500839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };
> +
> +  meta = with lib; {
> +    description = "Multi-system chiptune tracker compatible with DefleMask modules";
> +    inherit (src.meta) homepage;

```suggestion
    homepage = "https://github.com/tildearrow/furnace";
```
I am not copy pasting the link together a second time.
