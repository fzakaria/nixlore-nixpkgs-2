From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Mon, 27 Jun 2022 09:55:46 +0000
Message-ID: <175919.c1167142716@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1167142716
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thanks for your work, really appreciated!

I didn't know about RFC052, going to drop the static UIDs. Will also pick your fixed user check in the manage script as well as the StateDirectory stuff.

Regarding configuration, I don't really see the benefit in this case, but I might be missing something? You can already override STATIC_ROOT or PYTHON_PATH by just setting settings.PYTHON_PATH to whatever, no mkForce needed.
