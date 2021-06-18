From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: 5.58 -> 5.59
Date: Fri, 18 Jun 2021 09:23:27 +0000
Message-ID: <127183.c863896233@nixpkgs.nixlore.dev>
In-Reply-To: <127183@nixpkgs.nixlore.dev>
References: <127183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127183#issuecomment-863896233
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6e3c1eb289f12111952505db827f14b8189281da

Builds and works fine with external ell, at a quick glance. I'm not actually sure how to test the mesh feature.

a52b2c7d2b06b82ca8e81e0eaba691e3e741aafc

This commit drops the `--enable-wiimote` flag. Looks like it's been default since 2012 https://github.com/bluez/bluez/commit/ff983074f8970bd60ad003f7f2f270f7aff17d27 :)

(feel free to squash/cherry-pick here, or I'll open a separate PR once this is merged)
