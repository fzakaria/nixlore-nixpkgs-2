From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxker: init at v0.1.5
Date: Sat, 08 Oct 2022 23:00:04 +0000
Message-ID: <195111.rc990705868@nixpkgs.nixlore.dev>
In-Reply-To: <195111.patch.61309fba90d7@nixpkgs.nixlore.dev>
References: <195111@nixpkgs.nixlore.dev> <195111.patch.61309fba90d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195111#discussion_r990705868
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oxker/default.nix b/pkgs/applications/misc/oxker/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  cargoPatches = [
> +    ./add-Cargo.lock.patch
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple tui to view & control docker containers ";
> +    homepage = "https://github.com/mrjackwills/oxker";

```suggestion
    homepage = "https://github.com/mrjackwills/oxker";
    changelog = "https://github.com/mrjackwills/oxker/blob/v${version}/CHANGELOG.md"
```
