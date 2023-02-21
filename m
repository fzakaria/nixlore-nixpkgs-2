From: "i10416" <i10416@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: session manager plugin for awscli2
Date: Tue, 21 Feb 2023 06:29:29 +0000
Message-ID: <217443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217443
X-GitHub-Login: i10416
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

It requires session manager plugin to port-forward requests to AWS private instances.
With aws-cli and session manager plugin, you can connect to instances in private subnet in secure way.

Is it possible to add option to awscli2 like `pkgs.awscli2.override { enableSSM = true; }` so that we can optionally install session manager plugin?

**Metadata**

* homepage URL: https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-install-plugin.html
* source URL: https://github.com/aws/session-manager-plugin
* license: Apache License 2.0
* platforms: unix, linux, darwin

**Related package**: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/awscli2/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217443
