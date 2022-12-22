From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot loader takes very long to start
Date: Thu, 22 Dec 2022 22:14:48 +0000
Message-ID: <207295.c1363396347@nixpkgs.nixlore.dev>
In-Reply-To: <207295@nixpkgs.nixlore.dev>
References: <207295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207295#issuecomment-1363396347
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this could be https://github.com/systemd/systemd-stable/commit/1c9e7fc8f28347e7151baa7163f0d5bb2cdb9611, which is included in 252.3 and upwards.

252.3 should be in staging, and 252.4 comes with https://github.com/NixOS/nixpkgs/pull/207119. Can you check with one of these versions? You should be able to just invoke `bootctl install` from one of these builds, without having to rebuild the world.
