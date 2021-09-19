From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop files created by Chromium should point to wrapper
Date: Sun, 19 Sep 2021 21:18:26 +0000
Message-ID: <138572.c922538455@nixpkgs.nixlore.dev>
In-Reply-To: <138572@nixpkgs.nixlore.dev>
References: <138572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138572#issuecomment-922538455
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what's happening here. On my system it seems to be fine:
```console
$ cat /nix/store/d8xc7ia5d1r47qqdlsxqn3j96ikqg076-chromium-unwrapped-93.0.4577.82/share/applications/chromium-browser.desktop | grep Exec
Exec=chromium %U
Exec=chromium
Exec=chromium --incognito
```
