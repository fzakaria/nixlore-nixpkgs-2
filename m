From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tlwg: 0.7.3
Date: Thu, 24 Nov 2022 08:52:24 +0000
Message-ID: <202651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202651
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name:

current version: 0.6.4
desired version: 0.7.3

###### Notify maintainers

maintainers: @yrashk

###### Note for maintainers

It's been several years since the dependency has been updated, and the latest release is a year old (https://github.com/tlwg/fonts-tlwg/releases/tag/v0.7.3).

I tried to do the low-hanging, quick update, but it did not work because of a error with autoreconf. I'm unfamiliar with the toolchain.
```nix
stdenv.mkDerivation rec {
  pname = "tlwg";
  version = "0.7.3";

  src = fetchFromGitHub {
    owner = "tlwg";
    repo = "fonts-tlwg";
    rev = "v${version}";
    sha256 = "sha256-hWiH5KJnYTdcrm+Kzn9HUQry8ry3SKzjA6/0536kCLQ=";
  };
  # ...
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202651
