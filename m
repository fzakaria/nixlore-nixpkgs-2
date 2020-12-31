From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-confinement: use /var/empty as chroot mountpoint
Date: Thu, 31 Dec 2020 14:12:53 +0000
Message-ID: <108028.c752968724@nixpkgs.nixlore.dev>
In-Reply-To: <108028@nixpkgs.nixlore.dev>
References: <108028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108028#issuecomment-752968724
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000: That's not the main issue because the test fails with the APIVFS changes of the last systemd update.

**edit:** Ah, maybe I wasn't clear here, with "visibility" I was referring to the fact that ofborg didn't mark the failures "red enough" =)
