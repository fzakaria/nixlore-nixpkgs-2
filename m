From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Move `pam_fprintd.so` after `pam_unix.so`
Date: Wed, 06 Mar 2024 16:33:26 +0000
Message-ID: <171140.c1981280841@nixpkgs.nixlore.dev>
In-Reply-To: <171140@nixpkgs.nixlore.dev>
References: <171140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171140#issuecomment-1981280841
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, no one made a config PR yet sadly...

That does not mean we should merge a broken PR instead.

And someone actually made a PR with what looked like a proper fix but there was still a bug and we lack people familiar with PAM to review it: https://github.com/NixOS/nixpkgs/pull/282322

**Edit:** Fixed in https://github.com/NixOS/nixpkgs/pull/321591
