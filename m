From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: fix build on darwin/others
Date: Sun, 14 Nov 2021 18:15:36 +0000
Message-ID: <145953.c968339626@nixpkgs.nixlore.dev>
In-Reply-To: <145953@nixpkgs.nixlore.dev>
References: <145953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145953#issuecomment-968339626
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145953` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- krunner-pass
- pass-wayland

  3 packages failed to build:

- pass-secret-service
- python38Packages.pypass
- python39Packages.pypass

  5 packages built:

- memo
- pass (pass-nodmenu)
- passExtensions.pass-import
- qtpass
- tree
