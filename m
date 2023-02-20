From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Mon, 20 Feb 2023 12:32:18 +0000
Message-ID: <214383.c1436938360@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1436938360
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I just realized that the updated commit (with the meta.maintainers entry) won't work on release-22.11 directly since I didn't exist in the maintainers list back then. So you'd need to cherry-pick 62f73c78df (commit adding me to the maintainers list) as well, or you'd have to remove the meta.maintainers entry from the commit.
