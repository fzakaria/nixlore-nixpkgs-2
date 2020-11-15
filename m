From: "mwilsoncoding" <mwilsoncoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maintainers: mwilsoninsight -> maxwilson
Date: Sun, 15 Nov 2020 14:48:21 +0000
Message-ID: <103905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103905
X-GitHub-Login: mwilsoncoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I contributed my first package under a GitHub account that was bespoke to my employer at the time.

This contact information is more persistent.

I also recently did the debugging necessary to change the `utsushi` driver from using `gitlab/utsushi/imagescan` to `gitlab/utsushi/utsushi`. [Details](https://gitlab.com/utsushi/utsushi/-/issues/98)

###### Things done

- [x] Changed contact info in `maintainers/maintainer-list.nix`
  - `vim maintainers/maintainer-list.nix`
- [x] Changed all mentions of `mwilsoninsight` in nixpkgs to `maxwilson`
  - `for f in $(grep -r 'mwilsoninsight' . | cut -d ':' -f1); do sed -i 's/mwilsoninsight/maxwilson/g' $f; done`
- [x] Added self to maintainer list for `utsushi`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103905
base-commit: 79b78663e52de262f662e8a2ee472209e07f0b63
