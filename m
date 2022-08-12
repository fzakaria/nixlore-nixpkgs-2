From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka{,-bin}: 15.5.2 -> 15.6.3
Date: Fri, 12 Aug 2022 20:16:44 +0000
Message-ID: <185824.c1213480672@nixpkgs.nixlore.dev>
In-Reply-To: <185824@nixpkgs.nixlore.dev>
References: <185824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185824#issuecomment-1213480672
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did and it fails as:
```console
setting SOURCE_DATE_EPOCH to timestamp 1659758719 of file Iosevka-15.6.3/verdafile.mjs
patching sources
configuring
building
sh: line 1: verda: command not found
error: builder for '/nix/store/pdmn0ls6dxkc6w2k7mbl5cgpcbr2jq2f-iosevka-15.6.3.drv' failed with exit code 127;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/xq8ffccmwjcfs61kpgpw9gkzx7qbkpqz-iosevka-15.6.3.tar.gz
       > source root is Iosevka-15.6.3
       > setting SOURCE_DATE_EPOCH to timestamp 1659758719 of file Iosevka-15.6.3/verdafile.mjs
       > patching sources
       > configuring
       > building
       > sh: line 1: verda: command not found
       For full logs, run 'nix log /nix/store/pdmn0ls6dxkc6w2k7mbl5cgpcbr2jq2f-iosevka-15.6.3.drv'.
```
