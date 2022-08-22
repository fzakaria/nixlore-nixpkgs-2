From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS patch 'nss-3.15.4-pem-support-20140109.patch.xz' URL is a 404
Date: Mon, 22 Aug 2022 22:58:32 +0000
Message-ID: <187314.c1223292515@nixpkgs.nixlore.dev>
In-Reply-To: <187314@nixpkgs.nixlore.dev>
References: <187314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187314#issuecomment-1223292515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to to download the file from web.archive.org and add it with ``nix store add-file``.

```
wget https://web.archive.org/web/20210305023555/http://dev.gentoo.org/~polynomial-c/mozilla/nss-3.15.4-pem-support-20140109.patch.xz
nix store add-file nss-3.15.4-pem-support-20140109.patch.xz
```
