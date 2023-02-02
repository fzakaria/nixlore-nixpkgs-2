From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Thu, 02 Feb 2023 18:37:53 +0000
Message-ID: <214193.c1414193475@nixpkgs.nixlore.dev>
In-Reply-To: <214193@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#issuecomment-1414193475
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added some simple tests here; I initially added a test that actually started a VM and tested it, but since Multipass fetches the VM images from the internet, the tests don't pass, so I've removed them for now.

Thank you a lot for this! Can you rebase your branch into three commits:
- maintainer introduction commit
- multipass: init at 1.11.0
- nixos/multipass: init

separating package and module if possible :). (you can keep tests in the module commit, if it's too annoying, make it two commits with `multipass: init at 1.11.0`
