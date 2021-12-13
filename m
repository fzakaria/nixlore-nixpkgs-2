From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-{desktop,desktop-wayland,web}: security update to 1.9.7
Date: Mon, 13 Dec 2021 15:24:21 +0000
Message-ID: <150552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150552
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name:
- `element-desktop`
- `element-desktop-wayland`
- `element-web`

current version: 1.9.5
desired version: 1.9.7

###### Notify maintainers

maintainers: @ma27 @fadenb @mguentner @ekleog @ralith @mjlbach @dandellion @sumnerevans

###### Note for maintainers

<https://matrix.org/blog/2021/12/13/disclosure-buffer-overflow-in-libolm-and-matrix-js-sdk> and <https://matrix.org/blog/2021/12/03/pre-disclosure-upcoming-security-release-of-libolm-and-matrix-js-sdk>
There seems to be a not yet disclosed security release. I created a RR for olm in #150550.

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150552
