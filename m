From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: add `extraArgs` and properly escape systemd exec args
Date: Mon, 11 Apr 2022 18:58:31 +0000
Message-ID: <168292.c1095439461@nixpkgs.nixlore.dev>
In-Reply-To: <168292@nixpkgs.nixlore.dev>
References: <168292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168292#issuecomment-1095439461
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes, the `escapeShellArgs` change actually breaks the module, and the test didn't catch it because it's disabled in CI due to lack of precision clocks. Marking this as a draft again until I figure out the fix.
