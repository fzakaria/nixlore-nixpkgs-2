From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-lint: 6.8.2 -> 6.8.5
Date: Tue, 01 Nov 2022 13:49:23 +0000
Message-ID: <198945.r1163368736@nixpkgs.nixlore.dev>
In-Reply-To: <198945@nixpkgs.nixlore.dev>
References: <198945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198945#pullrequestreview-1163368736
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me (tested on macos) and looks like this version of `ansible-lint` makes `pip` in `propagatedBuildInputs` obsolete (as proposed here: https://github.com/NixOS/nixpkgs/pull/198756/commits/bc71cd391c5c4a170bf06d7e6d73763e14dfc8c4).
I'll close the older PRs.

Reviewed-by: sengaya <sengaya@users.noreply.github.com>
