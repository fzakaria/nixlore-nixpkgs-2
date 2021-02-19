From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Fri, 19 Feb 2021 23:07:17 +0000
Message-ID: <113716.c782438136@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-782438136
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I wasn't aware of this option, I'd guess so :)
However there's another usecase I'd like to cover: sometimes I only need a wifi net temporarily and then I really don't want to nixos-rebuild my system. Also, it can be helpful to initially configure a net with e.g. wpa_gui and "persist" it later on :)
