From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] nss: 3.72 -> 3.73, fix CVE-2021-43527
Date: Thu, 02 Dec 2021 00:41:50 +0000
Message-ID: <148228.c984187104@nixpkgs.nixlore.dev>
In-Reply-To: <148228@nixpkgs.nixlore.dev>
References: <148228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148228#issuecomment-984187104
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBF opensmtpd is just the first nixos test I wrote and linked as a nixosTest so it's just the only one I always use for tests where I don't have any specific idea :sweat_smile: In practice I checked on the first nss PR and the nss PR on master did cause a rebuild through libblockdevice -> udisks -> dbus if I remember correctly, so I assumed it'd validate at least the bare minimum (ie. probably no packaging error on our side) and hydra can take care of the rest (ie. verifying that the update actually works with nss' reverse-dependencies)
