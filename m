From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datadog-agent: Update to v7
Date: Sat, 28 Nov 2020 10:32:57 +0000
Message-ID: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

datadog-agent v7 is available (https://github.com/DataDog/datadog-agent) and uses python3 by default. There are many new integrations (https://github.com/DataDog/integrations-core) which are incompatible with v6.
The build process seems to have changed, the upgrade steps (https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/dd-agent/README.md) do not work because there is no `Gopkg.lock` in the datadog-agent repository. As someone who does not know Go I do not know how to proceed.

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: datadog-agent

current version: 6.11.2
desired version: 7.24

###### Notify maintainers

maintainers: @thoughtpolice @domenkozar @rvl

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105221
