From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.plugins: update
Date: Thu, 20 Jul 2023 07:29:31 +0000
Message-ID: <242493.c1643419680@nixpkgs.nixlore.dev>
In-Reply-To: <242493@nixpkgs.nixlore.dev>
References: <242493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242493#issuecomment-1643419680
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dritter, @Janik-Haag, @GenericNerdyUsername
After updating my flake to the current NixOS unstable, I got the error:

```
clion-with-plugins> sed: can't read /nix/store/nzi9z8l4f8viqsm1npq9q68q13ks5x9l-clion-with-plugins-2023.1.4/bin/.clion-wrapped: No such file or directory
error: builder for '/nix/store/ahdk3nnwiif1pm7gj3lz97pg67nzz5ln-clion-with-plugins-2023.1.4.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/3kp0vv2dj9plrhgr2fmi9y2m13dg2rig-clion-with-plugins-2023.1.4_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ydd790yw28vdx8sdcp9xpq64kpk77xl6-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fajl1wk8cxvkcghi7xbdx0fdhjs20ggh-system-path.drv' failed to build
```

(config: https://github.com/pbek/nixcfg/blob/72f0331775f85aac4f1b4e30162a720c43b15ae5/modules/mixins/jetbrains.nix#L20>

Did anyone else have this?
