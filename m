From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GNOME updates 2023-06-09 (staging)
Date: Fri, 09 Jun 2023 11:08:45 +0000
Message-ID: <236817.r1471739709@nixpkgs.nixlore.dev>
In-Reply-To: <236817@nixpkgs.nixlore.dev>
References: <236817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236817#pullrequestreview-1471739709
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> After 3 (?) release, at-spi2-core finally re-depends on systemd with meson flags we used...

If I am reading the diff correctly, the changes are only relevant when explicit path for dbus-broker is not set.

The only problematic part was  the regression in 2.48.1, which broke it when built with support for both broker & daemon on broker-only systems (originally reported by Arch people in `#gnome-hackers` channel). And the subsequent breakage resulting from an attempted fix.

---

Other changes look good.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
