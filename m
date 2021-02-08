From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *FlagsArray do not work as people expect them to
Date: Mon, 08 Feb 2021 11:33:33 +0000
Message-ID: <112054.c775080787@nixpkgs.nixlore.dev>
In-Reply-To: <112054@nixpkgs.nixlore.dev>
References: <112054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112054#issuecomment-775080787
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now, I opened a PR adding a lint for this to nixpkgs-hammering: [jtojnar/nixpkgs-hammering#30](https://github.com/jtojnar/nixpkgs-hammering/pull/30)

If you have a linter, it would be nice to warn on every List's `toString` forcing user to make a choice between `lib.concatStringsSep " "` and `lib.escapeShellArgs` and write that explicitly.
