From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Mon, 01 Aug 2022 06:54:40 +0000
Message-ID: <183072.c1200788511@nixpkgs.nixlore.dev>
In-Reply-To: <183072@nixpkgs.nixlore.dev>
References: <183072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183072#issuecomment-1200788511
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hydra notifications didn't work.  Let me post a real example:

> The status of Hydra job ‘nixos:release-18.03:nixpkgs.supercollider.x86_64-linux’ has changed from "Success" to "Dependency failed".  For details, see
>
>  https://hydra.nixos.org/build/70685138
>
> This may be due to 16697 commits by ...

And no, it was not notifying _maintainers_.  Well the above was extreme case, but normally we have evals after a hundred commit or so, so this approach just can't work with the current popularity of NixPkgs.

Note that most of the throw messages in that list are completely legitimate and not errors, so there's even no point in notifying.  (marked as broken or otherwise not supported on a given platform)
