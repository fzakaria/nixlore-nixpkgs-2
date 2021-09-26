From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: load kwayland-integration plugin
Date: Sun, 26 Sep 2021 15:27:16 +0000
Message-ID: <139537.c927324174@nixpkgs.nixlore.dev>
In-Reply-To: <139537@nixpkgs.nixlore.dev>
References: <139537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139537#issuecomment-927324174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139537` at de5ffe51 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages failed to build:

- libsForQt512.kbookmarks <https://gist.github.com/d4be1bcf0978ea22be01d0d5be5dbbd4>
- libsForQt512.kcrash <https://gist.github.com/be163574ff27ae13c391632874f6a545>
- libsForQt512.kemoticons <https://gist.github.com/9f73317cfac425cd447e732ebcd39d3f>
- libsForQt512.kglobalaccel <https://gist.github.com/aec70d7be3318563961401f7376177fb>
- libsForQt512.knotifications <https://gist.github.com/4a940f8deca6192a389cfa1dcdc78851>
- libsForQt512.kservice <https://gist.github.com/1a57bc392087692a2b38c7cdbc5d6198>
- libsForQt512.ktextwidgets <https://gist.github.com/f795ac9efc1e4b979a8cb58de5e2ec23>
- libsForQt512.kwallet <https://gist.github.com/0314a910533b00b231f62c15e5b91f02>
- libsForQt512.kwindowsystem <https://gist.github.com/46b211df289487c897f567713742aa25>
- libsForQt512.kxmlgui <https://gist.github.com/68c2c02a3cf5e7fa7585d01e73135ea6>
- libsForQt514.kbookmarks <https://gist.github.com/70576d58b9bf0cf6134a437751f22525>
- libsForQt514.kcrash <https://gist.github.com/7a3447ff86275e37291a3b50a1657a02>
- libsForQt514.kemoticons <https://gist.github.com/a3ee21a05da49b5f9f1ccfe867c7f01b>
- libsForQt514.kglobalaccel <https://gist.github.com/dbfbc8a7cba359ca2fe05f3101629bd9>
- libsForQt514.knotifications <https://gist.github.com/f63110ed483af1c5b1274e8e2c8c1133>
- libsForQt514.kservice <https://gist.github.com/491631c5c73d649343e02c56a6dbdcb3>
- libsForQt514.ktextwidgets <https://gist.github.com/e86d989b17623d905048965b129647df>
- libsForQt514.kwallet <https://gist.github.com/a356fc4983a53b02371a8cfdd49f862f>
- libsForQt514.kwindowsystem <https://gist.github.com/411f0bd6b806370d58a09c2645662a6f>
- libsForQt514.kxmlgui <https://gist.github.com/ddf62a82e32b3419cba8a71d0dafb253>

  730 packages skipped due to time constraints:

- ajour
- calamares
- calligra
- copyq
- digikam
- falkon
- fcitx5-configtool
- fcitx5-with-addons
- gmic-qt-krita
- heaptrack
- ...

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139537` at de5ffe51 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages failed to build:

- libsForQt512.kbookmarks <https://gist.github.com/9c63b875b001a700d4f3d8f595e257ac>
- libsForQt512.kcrash <https://gist.github.com/9e9825ecd7e25c38522fedee8430a83e>
- libsForQt512.kemoticons <https://gist.github.com/ab86c1b2a46c47ad0bd13800044b045f>
- libsForQt512.kglobalaccel <https://gist.github.com/b947ce3d5734351ae334986dc024c744>
- libsForQt512.knotifications <https://gist.github.com/ab42be313b4e009e60c31340781888a7>
- libsForQt512.kservice <https://gist.github.com/1bb88913fa4178e86dc4652bc2935c24>
- libsForQt512.ktextwidgets <https://gist.github.com/84e0600e737def8339cf211ab412ab70>
- libsForQt512.kwallet <https://gist.github.com/647666475d9da8987c8b238e4104260c>
- libsForQt512.kwindowsystem <https://gist.github.com/aa0093f9c3942023127d47afc2d28f56>
- libsForQt512.kxmlgui <https://gist.github.com/78fba629bfbe5183c3f32f9d16467077>
- libsForQt514.kbookmarks <https://gist.github.com/ec86c4d70db6e7116ee906bd040683cc>
- libsForQt514.kcrash <https://gist.github.com/f8d3e6961d95d60ad92aebc4d1fe781b>
- libsForQt514.kemoticons <https://gist.github.com/c2c496939bb02e18f4b010c766a02b13>
- libsForQt514.kglobalaccel <https://gist.github.com/ea765c6f9725440fa0a3200b5eaab61a>
- libsForQt514.knotifications <https://gist.github.com/9018ab58f8c1ce1f1859752ecad1071c>
- libsForQt514.kservice <https://gist.github.com/78b143f56dd4bb72b08bd3d199847ec1>
- libsForQt514.ktextwidgets <https://gist.github.com/d28497d7cedcdbff94e2e91748ef746d>
- libsForQt514.kwallet <https://gist.github.com/3b932610247376bf20f17cb10087b90a>
- libsForQt514.kwindowsystem <https://gist.github.com/775f04804d15f4e13dde77f760b688d4>
- libsForQt514.kxmlgui <https://gist.github.com/a39042ed8ad18b26d70bb89b7dc91e2c>

  769 packages skipped due to time constraints:

- ajour
- amarok (amarok-kf5)
- angelfish
- bcompare
- calamares
- calligra
- colord-kde
- copyq
- digikam
- falkon
- ...

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
