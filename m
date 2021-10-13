From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postman: 8.10.0 -> 9.0.4
Date: Wed, 13 Oct 2021 12:33:16 +0000
Message-ID: <141492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141492
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: `postman`

current version: 8.10.0
desired version: 9.0.4

###### Notify maintainers

maintainers: @xurei @evanjs @SebTM

###### Note for maintainers

I pushed #141490 to address this version bump. It seems to work against my OS flake (builds and window opens). I haven't tested all features to see if this version has any bugs, though. Note that the `.tar.gz`  structure seems to have changed a little bit. There's no more `_Postman` binary. So, my PR changes some of the paths for `patchelf` and `cp`/`mv` operations.

Happy to make any changes or clear up any confusion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141492
