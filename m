From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Rose-Pine GTK] two years out of date. added variants and iconset
Date: Tue, 03 Jan 2023 15:53:15 +0000
Message-ID: <208893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208893
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: rose-pine-gtk-theme

current version: unstable-2021-02-22, rev 9cd2dd449f911973ec549231a57a070d256da9fd
desired version:  unstable-2022-09-01, rev 7a4c40989fd42fd8d4a797f460c79fc4a085c304

###### Notify maintainers

maintainers: @romildo

###### Note for maintainers

Please tag this issue in your PR.

###### Additional Info

Rose-pine as of right now includes gtk3 and gtk4 elements, gnome shell themes, and icon sets. There are three variants, though, rose-pine-dawn, rose-pine-moon, and rose-pine. You could make three separate packages or just let users set their gtk-theme to whatever name. I think that separate packages are better since the latter option requires the user to inspect the source or the contents of /run/current-system/sw/share/themes to see that there are multiple variants.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208893
