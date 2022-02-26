From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.matklad.rust-analyzer 0.2.384 out of date, missing security updates
Date: Sat, 26 Feb 2022 18:02:32 +0000
Message-ID: <162010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162010
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Notes

`rust-analyzer` itself has been steadily updated in nixpkgs but nixpkgs' packaging of its bundled vscode extension, `vscode-extensions.matklad.rust-analyzer` has not been updated in >2 months.

Additionally, during this time, the extension's dependencies have been updated to remove at least two security vulnerabilities: https://github.com/rust-analyzer/rust-analyzer/pull/11420.

I would like to help keep this extension up to date, but I am unfortunately insufficiently familiar with nixpkgs' `nodePackages` infrastructure (and the extension's packaging's use of it) to prepare an appropriate PR.

Thus:

a) can someone who is familiar with the extension's packaging please update it, perhaps to 0.3.953 or to one of the recent git tags such as https://github.com/rust-analyzer/rust-analyzer/releases/tag/2022-02-22, to match `rust-analyzer`?

b) additionally, if/when you do, could you also add a paragraph of comments (maybe to the nixpkgs manual, if not directly in the code?) on what the steps are to update it so that this is more clear?

Thanks!

courtesy cc: @inicola, who has been improving the extensions' compatibility with NixOS.

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: vscode-extensions.matklad.rust-analyzer

current version: 0.2.384
desired version: 0.4-dev

###### Notify maintainers

maintainers: @jonringer

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162010
