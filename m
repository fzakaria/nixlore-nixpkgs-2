From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nomad NixOS module, specific user and group for use with Vault Agent
Date: Tue, 09 Mar 2021 19:06:55 +0000
Message-ID: <115596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115596
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm running Vault Agent which takes in templates and substitutes in secrets from the [Vault](https://www.vaultproject.io/), a distributed credentials manager. I want to keep those template results as secret as possible which means I need to tightly control the permissions which is not possible with randomly generated systemd users and groups afaik.

## Proposal
Allow the user to specify the exact user and group in the Nomad module.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115596
