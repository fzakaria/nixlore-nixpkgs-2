From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Sat, 28 Jan 2023 01:01:02 +0000
Message-ID: <162385.c1407234095@nixpkgs.nixlore.dev>
In-Reply-To: <162385@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#issuecomment-1407234095
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin:

- 19 packages marked as broken and skipped: (omitted)

- 54 packages failed to build:
acl2 coccinelle cvehound isabelle isabelle-components.isabelle-linter jackline ocamlPackages.arp ocamlPackages.cohttp-mirage ocamlPackages.conduit-mirage ocamlPackages.dns-certify ocamlPackages.dns-cli ocamlPackages.dns-client ocamlPackages.dns-mirage ocamlPackages.dns-resolver ocamlPackages.dns-server ocamlPackages.dns-stub ocamlPackages.elina ocamlPackages.git-mirage ocamlPackages.git-paf ocamlPackages.git-unix ocamlPackages.happy-eyeballs-lwt ocamlPackages.happy-eyeballs-mirage ocamlPackages.irmin-git ocamlPackages.irmin-graphql ocamlPackages.irmin-http ocamlPackages.irmin-mirage-git ocamlPackages.irmin-mirage-graphql ocamlPackages.llvm ocamlPackages.mimic-happy-eyeballs ocamlPackages.mirage-nat ocamlPackages.paf ocamlPackages.paf-cohttp ocamlPackages.paf-le ocamlPackages.plotkicadsch ocamlPackages.ppx_python ocamlPackages.pyml ocamlPackages.pythonlib ocamlPackages.soundtouch ocamlPackages.taglib ocamlPackages.tcpip ocamlPackages.torch ocamlPackages.tsdl ocamlPackages.tsdl-image ocamlPackages.tsdl-mixer ocamlPackages.tsdl-ttf python310Packages.angrcli python310Packages.deal python310Packages.deal-solver python310Packages.icontract python310Packages.pylddwrap python311Packages.angr python311Packages.angrcli python311Packages.angrop stog

- 842 packages built: (omitted)

Checking if they're already failing on master.
