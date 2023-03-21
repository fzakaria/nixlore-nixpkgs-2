From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Tue, 21 Mar 2023 23:47:55 +0000
Message-ID: <206495.c1478735003@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1478735003
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @deftdawg Try the nix shell I've provided (Sorry might rebuild everything). Also (I'm not sure) but might be an issue with the mismatch between unstable vs 22.11. Also might be related to an outdated nix profile? At least back when `nix-env -iA` was still a thing you'd run into similar issues frequently.
> 
> ```
> nix shell github:zhaofengli/nixpkgs/bambu-studio#bambu-studio
> bambu-studio
> ```

Thanks @norpol.  Result is the same, it's probably something with my setup...

The nix store artifact is the same when I build it through `nix install profile` or `nix shell`, maybe because it's cached... 

In both cases it uses this:
`/nix/store/ppiyw7yyfgh67yfb83z1ay9jcy1gymyx-bambu-studio-01.05.00.59/bin/bambu-studio`

Is that the same hash you have for it?
