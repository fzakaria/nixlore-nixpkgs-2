From: "ocelik94" <ocelik94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [vmware-guest] Graphical Issues in NixOS as VMware Guest Machine (mostly chromium and vscode)
Date: Wed, 28 Jun 2023 21:33:07 +0000
Message-ID: <239598.c1612137218@nixpkgs.nixlore.dev>
In-Reply-To: <239598@nixpkgs.nixlore.dev>
References: <239598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239598#issuecomment-1612137218
X-GitHub-Login: ocelik94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kjeremy,

As I am not facing this problem on arch it must exist a fix.

Disabling GPU in the browser makes it unusable. afaik everything web-based seems to have this issue.

Using iGPU also resolves this problem so it must be related to nvidia. In https://github.com/vmware/open-vm-tools/issues/674 I got recommended to compare the nixos package of open-vm-tools
