From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle-grinder: init at 0.15.0
Date: Sat, 24 Oct 2020 14:09:05 +0000
Message-ID: <101503.r516280516@nixpkgs.nixlore.dev>
In-Reply-To: <101503@nixpkgs.nixlore.dev>
References: <101503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101503#pullrequestreview-516280516
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This works for me - There's one small issue but I don't think it's essential though:

It seems that agrind has a built in `--self-update` feature, which is a little bit messy in nix. If it's possible to disable, it would be nice to, otherwise we'll have to live with it being a bit weird.

Reviewed-by: endocrimes <endocrimes@users.noreply.github.com>
