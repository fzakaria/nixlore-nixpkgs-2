From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.arrow: major version bump to version 1.0.3
Date: Mon, 22 Mar 2021 13:39:27 +0000
Message-ID: <117227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117227
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: arrow

current version: 0.17.0
desired version: 1.0.3

###### Notify maintainers

maintainers: @thoughtpolice

###### Note for maintainers

The `arrow` Python package was recently bumped to the new major version one. Due to multiple packages depending on it - and transitive dependencies - just bumping the package version results in a huge amount of failed builds. I tried this in #116831 because the new arrow version is a new dependency for watson. However, this does not went as planed.

Thus, I would like to notify the maintainer, @thoughtpolice. Thanks a lot for your work.

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117227
