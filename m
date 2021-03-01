From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx: wrap with xmodmap in PATH
Date: Mon, 01 Mar 2021 22:41:41 +0000
Message-ID: <114782.c788358928@nixpkgs.nixlore.dev>
In-Reply-To: <114782@nixpkgs.nixlore.dev>
References: <114782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114782#issuecomment-788358928
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114782` at 8813b5a1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- mlterm

  17 packages built:

- fcitx <https://gist.github.com/0c3d305b45fb98bfdcbfa3806b3df0da>
- fcitx-configtool <https://gist.github.com/9e1d1159824e0ea9d629d7454983c2b5>
- fcitx-engines.anthy <https://gist.github.com/aa5e719f0fa244177b993211ec44f622>
- fcitx-engines.chewing <https://gist.github.com/41d6145053c5cfe38c92bad253ba86b6>
- fcitx-engines.cloudpinyin <https://gist.github.com/226cca97ba2789009843d9767d88fde7>
- fcitx-engines.hangul <https://gist.github.com/b6f1f8c536aef22ca17b1c4d8b31e943>
- fcitx-engines.libpinyin <https://gist.github.com/096e11a0f61d75dcc735a58a50aaaf1e>
- fcitx-engines.m17n <https://gist.github.com/6fe099c9f3dbf8d29897d6dc3800bfd9>
- fcitx-engines.mozc <https://gist.github.com/f6b7a9186d3608a0849d92322bafed1a>
- fcitx-engines.rime <https://gist.github.com/19778d13c44cb589ff906e8dc9894313>
- fcitx-engines.skk <https://gist.github.com/6ebb8055b0fda9404377e38d50eed655>
- fcitx-engines.table-extra <https://gist.github.com/27436c512a66874adf8e136e7c42d3b3>
- fcitx-engines.table-other <https://gist.github.com/d7c6c012bcc34e250ae0b8031b88808e>
- fcitx-engines.unikey <https://gist.github.com/c44936adcfde32d72792e64980dc32ea>
- libsForQt5.fcitx-qt5 <https://gist.github.com/aee7bfacf5f1c171dd4231a14e14fc05> (libsForQt515.fcitx-qt5 ,plasma5Packages.fcitx-qt5)
- libsForQt512.fcitx-qt5 <https://gist.github.com/9b3f183acfd660f606e278839e970dd8>
- libsForQt514.fcitx-qt5 <https://gist.github.com/eb6d229620b95c9f855aa3ba6ddf3d62>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/inputmethods/fcitx/unwrapped.nix:101:5:
```
    |
101 |     license     = licenses.gpl2;
    |     ^
```
--------

Result of `nixpkgs-review pr 114782` at 8813b5a1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- octavePackages.vrml

  19 packages built:

- fcitx <https://gist.github.com/6bd78c63e42391614942c53a2bf53cee>
- fcitx-configtool <https://gist.github.com/89c99885fcfd3062d53d14be5022ec11>
- fcitx-engines.anthy <https://gist.github.com/f2fa6c82933cc34153407dfe3b2dd1c3>
- fcitx-engines.chewing <https://gist.github.com/ce3e72744b5e533f8d2040d692c75682>
- fcitx-engines.cloudpinyin <https://gist.github.com/8436497be0b25cd192d08c26f8bad484>
- fcitx-engines.hangul <https://gist.github.com/81fd7d838af08121fe146293ba3817e3>
- fcitx-engines.libpinyin <https://gist.github.com/026ffbad586e20d10bd0d6b902ed80f6>
- fcitx-engines.m17n <https://gist.github.com/bed8462647ed5ad64a335ac129ce2475>
- fcitx-engines.mozc <https://gist.github.com/f62f4f68ef93dda773e23a827ca0eaac>
- fcitx-engines.rime <https://gist.github.com/55ddbb647bbbc722febff5889de2b879>
- fcitx-engines.skk <https://gist.github.com/81e3d139aafd8900cf3eb20f480c8654>
- fcitx-engines.table-extra <https://gist.github.com/7dc2e682bd1f6106bf2e8890d0ff64db>
- fcitx-engines.table-other <https://gist.github.com/911c46f3056a115872b76ed771230a30>
- fcitx-engines.unikey <https://gist.github.com/054a68b7f06ae926f8e470c44d7f9e6e>
- libsForQt5.fcitx-qt5 <https://gist.github.com/425be4620e773c367b466bfec70b04dc> (libsForQt515.fcitx-qt5 ,plasma5Packages.fcitx-qt5)
- libsForQt512.fcitx-qt5 <https://gist.github.com/90f2807fa1f28280c85bbcd0294825f8>
- libsForQt514.fcitx-qt5 <https://gist.github.com/7cdd0a027474b1556aaa68241f98771f>
- mlterm <https://gist.github.com/40fc2ff4346717c6f30fa303592f5578>
- octavePackages.miscellaneous <https://gist.github.com/dd3c47c90e77c176b2f94688f0b7cc96>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/inputmethods/fcitx/unwrapped.nix:101:5:
```
    |
101 |     license     = licenses.gpl2;
    |     ^
```
