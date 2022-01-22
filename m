From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Watchman 4.9 is 4+ years old
Date: Sat, 22 Jan 2022 17:13:33 +0000
Message-ID: <156177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156177
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: watchman

current version: 4.9.0
desired version: 2022.01.17.00

###### Notify maintainers

maintainers: @cstrahan

###### Note for maintainers

Please tag this issue in your PR.

## Watchman is effectively versionless now
[From the watchman website](https://facebook.github.io/watchman/docs/install.html#binary-downloads-for-linux-macos-and-windows-beta):

> Watchman is continuously deployed as it passes our internal test validation inside Facebook and doesn’t use manually assigned or “approved” version numbers.

I'm not sure what this means when it comes to packaging in nix. The version strings are basically dates now, e.g.
```
watchman --version                                                                                                                                          ~/flexport/flexport
2022.01.17.00
```
I probably don't need the latest version, but switching to the homebrew installed version solved some mysterious bugs with dependent tools I was using (namely: `flow`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156177
