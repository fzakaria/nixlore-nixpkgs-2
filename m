From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Move `pam_fprintd.so` after `pam_unix.so`
Date: Fri, 29 Dec 2023 12:53:51 +0000
Message-ID: <171140.r1798974937@nixpkgs.nixlore.dev>
In-Reply-To: <171140@nixpkgs.nixlore.dev>
References: <171140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171140#pullrequestreview-1798974937
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> However, this now requires first entering an empty
password before being prompted for a fingerprint.

This is a downgrade IMO.

Maybe something like https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-1627779037 would work better.
