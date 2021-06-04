From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnetCorePackages.net_5_0 is out of date, and out of sync with sdk_5_0
Date: Fri, 04 Jun 2021 21:15:42 +0000
Message-ID: <125735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125735
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)
  - #112582 is also out of date

###### Project name
`nix search` name: (I'm not sure how to check this on a system with flakes)

current version: 5.0.0 / 5.0.3
desired version: 5.0.6

###### Additional note
I have a PR open for packaging netcoredbg (#103940). Building netcoredbg requires knowing the version of the runtime bundled with the SDK. Currently, the `net_5_0` package and `sdk_5_0` package are out of sync, making this difficult. The easiest solution would be to make sure to keep these in sync, but another option might be to add something like `passthrough.runtimeVersion`.

###### Notify maintainers

maintainers: @kuznero

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125735
