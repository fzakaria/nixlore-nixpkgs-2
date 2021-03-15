From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update envoy to 1.17.1
Date: Mon, 15 Mar 2021 16:29:29 +0000
Message-ID: <116439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116439
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: envoy

current version: 1.16.2
desired version: 1.17.1

###### Notify maintainers

maintainers: @lukegb

###### Note for maintainers

I was trying to update this package.  Simply changing the version won't work because  the patches can't be applied anymore.  Removing the patches don't work either.  Then bazel is complaining that the wrong version of bazel is specified in the workspace file.  I think I know to little about bazel to update this package myself.

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116439
