From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Semgrep crashes on `semgrep scan`
Date: Wed, 21 Sep 2022 14:05:00 +0000
Message-ID: <192149.c1253761879@nixpkgs.nixlore.dev>
In-Reply-To: <192149@nixpkgs.nixlore.dev>
References: <192149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192149#issuecomment-1253761879
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh i see.


https://github.com/returntocorp/semgrep/blob/v0.114.0/cli/setup.py#L90

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/semgrep/default.nix#L21

It should use "our" semgrep-core because of these bits. Im not sure why its changed since this file seems unchanged.
Might be a change in their "wrapper"
