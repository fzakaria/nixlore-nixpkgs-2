From: "hissssst" <hissssst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add meta section to modules
Date: Fri, 05 May 2023 17:56:53 +0000
Message-ID: <208161.c1536590187@nixpkgs.nixlore.dev>
In-Reply-To: <208161@nixpkgs.nixlore.dev>
References: <208161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208161#issuecomment-1536590187
X-GitHub-Login: hissssst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fails building with
```
error: attribute 'meta' missing

       at /nix/store/gdflzjv86wsbyfz59ddqkir0k2npw95q-source/pkgs/servers/http/nginx/generic.nix:191:24:

          190|     license     = [ licenses.bsd2 ]
          191|       ++ concatMap (m: m.meta.license) modules;
             |                        ^
          192|     platforms   = platforms.all;
```
