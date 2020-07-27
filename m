From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: fix extraConf configuration option
Date: Mon, 27 Jul 2020 09:24:57 +0000
Message-ID: <93171.c664234961@nixpkgs.nixlore.dev>
In-Reply-To: <93171@nixpkgs.nixlore.dev>
References: <93171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93171#issuecomment-664234961
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why this change would improve the ease of configurability.
In facts, I think it makes it harder (or impossible) to change these values: previously you could do a `lib.mkForce` to override the defaults but know they are placed before `extraConf`. So, unless cups gives priority the last value in order of appearance, you can't change them anymore.
