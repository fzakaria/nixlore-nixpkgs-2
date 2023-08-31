From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Move `pam_fprintd.so` after `pam_unix.so`
Date: Thu, 31 Aug 2023 04:52:20 +0000
Message-ID: <171140.c1700364673@nixpkgs.nixlore.dev>
In-Reply-To: <171140@nixpkgs.nixlore.dev>
References: <171140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171140#issuecomment-1700364673
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump. The formatting issue has been addressed. Still needs a rebase though.

> However, this now requires first entering an empty
password before being prompted for a fingerprint.

I think the current behavior also requires you to press enter, which is equivalent to entering an empty password anyway.
