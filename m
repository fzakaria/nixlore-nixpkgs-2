From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libva1-minimal on unstable
Date: Fri, 10 Feb 2023 23:28:25 +0000
Message-ID: <215664.c1426489029@nixpkgs.nixlore.dev>
In-Reply-To: <215664@nixpkgs.nixlore.dev>
References: <215664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215664#issuecomment-1426489029
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's the 32bit binary pulled by steam I think: 

```

error: builder for '/nix/store/09i95nwb112cxmz531jywzq1vp4ky8pz-libva-minimal-1.8.3.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/zyf3z4xbnjb4w53qyg5pk4xl4pimmwxd-libva-1.8.3.drv' failed to build
building '/nix/store/4mzl8sg2ixpkb13h6h8h7bgs0gwmxahd-libvirtd.conf.drv'...
error: 1 dependencies of derivation '/nix/store/22f3mdc3l9mklyf55w0d19dcmbdfj6c1-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cmjb4lfd3d74x5iay6sqc6psibpizb7n-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dzg6gqpr7czjjgi84kwq9naxbk086gaz-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3cmgcvjs0sc7y681r80ivfdq982l0qmn-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b1z67274zv281a31mhxnw94pq7g3vshf-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dy6cxrxakdqdbxychmxr9mri8p69bmaq-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/83nr0rz53wvn005cwbhijl7z64n12scv-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kj8c0hz4hkmfrbrx9sjc96d1049pjnpg-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7salk1j43vlckdap6dgc4ghhs6291ik6-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hkwhv91zs7p08n892cayhljnml9jjqmn-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jjlpgb64krq4bsjcg0y3f9kdgxgs455y-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/if298f5z9cf4ifh0llljrnlyh2mr4wmm-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hwf1vi6ak3kfldp6z4mx036v1v0j4giw-nixos-system-Purple-Sunrise-23.05pre452935.724bfc08923.drv' failed to build
```
