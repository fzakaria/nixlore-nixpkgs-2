From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Sat, 16 Jul 2022 17:36:52 +0000
Message-ID: <161805.c1186248324@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1186248324
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build the outline package I get following error:
```
building '/nix/store/a57hki45frkwmb2511jgs7djir924cnm-tmpfiles.d.drv'...
yarn config v1.22.19
success Set "yarn-offline-mirror" to "/nix/store/rwgz076ribv0j0xv1sc0jh5m28rr2l38-offline".
Done in 0.10s.
yarn install v1.22.19
[1/4] Resolving packages...
[2/4] Fetching packages...
[] 0/2122[] 6/2122[] 9/2122error Can't make a request in offline mode ("https://registry.yarnpkg.com/_babel_core___core_7.16.5.tgz")
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.

error: builder for '/nix/store/vk3bk1xdvi6ln3dwkmnci7f3ygsdrvik-outline-0.64.4.drv' failed with exit code 1
```
