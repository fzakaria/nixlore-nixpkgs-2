From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox + Flash does not compile
Date: Sun, 19 Jul 2020 12:52:14 +0000
Message-ID: <93472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93472
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream flash package has disappeared:

~~~
$ nix-build -A firefox
  /nix/store/vyldrsqq9n6f8mmygmrv0yk9zz7qi4x1-flash_player_npapi_linux.x86_64.tar.gz.drv
  /nix/store/r4pdrl9yx2p5aljcnky5ll5xh63dsz5i-flashplayer-32.0.0.387.drv
  /nix/store/zy95ml0dmvsgczwb1f32lg7gw4yzl7md-firefox-77.0.1.drv
building '/nix/store/vyldrsqq9n6f8mmygmrv0yk9zz7qi4x1-flash_player_npapi_linux.x86_64.tar.gz.drv'...

trying https://fpdownload.adobe.com/get/flashplayer/pdc/32.0.0.387/flash_player_npapi_linux.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror
builder for '/nix/store/vyldrsqq9n6f8mmygmrv0yk9zz7qi4x1-flash_player_npapi_linux.x86_64.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/r4pdrl9yx2p5aljcnky5ll5xh63dsz5i-flashplayer-32.0.0.387.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zy95ml0dmvsgczwb1f32lg7gw4yzl7md-firefox-77.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zy95ml0dmvsgczwb1f32lg7gw4yzl7md-firefox-77.0.1.drv' failed
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93472
