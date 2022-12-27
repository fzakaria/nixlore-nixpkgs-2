From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 252.1 -> 252.3
Date: Tue, 27 Dec 2022 18:06:26 +0000
Message-ID: <205946.c1366083167@nixpkgs.nixlore.dev>
In-Reply-To: <205946@nixpkgs.nixlore.dev>
References: <205946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205946#issuecomment-1366083167
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd [bug](https://github.com/systemd/systemd/issues/25363) is pretty bad as it leaves affected machines unbootable (I hit this today on my old HP desktop from 2013). Is there a way to short-circuit staging for this, to reduce the damage? Maybe add `systemd_252_3` and use that just for systemd-boot?
