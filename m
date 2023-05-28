From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: add environment config
Date: Sun, 28 May 2023 20:14:30 +0000
Message-ID: <234652.c1566249528@nixpkgs.nixlore.dev>
In-Reply-To: <234652@nixpkgs.nixlore.dev>
References: <234652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234652#issuecomment-1566249528
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Relatedly, I wanted to use the module to run a device in kiosk mode, which didn't work without WLR_LIBINPUT_NO_DEVICES. So I thought it would be a nice bonus to make that aspect easily discoverable in the module, without adding a specific option for it or making it an opinionated default in a way that's annoying to change.

I think a specific option would be better — it's still not very discoverable if it's just in the default value for environment (that's actually pretty surprising).
