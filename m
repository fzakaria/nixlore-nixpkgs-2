From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Shortcuts failed to find desktop file due to wrong letter cases
Date: Mon, 07 Jun 2021 09:07:43 +0000
Message-ID: <125592.c855753846@nixpkgs.nixlore.dev>
In-Reply-To: <125592@nixpkgs.nixlore.dev>
References: <125592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125592#issuecomment-855753846
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it then actually an upstream bug because KDE doesn't correctly recognise the file?

I asked a friend on Arch Linux, and the same issue exists. So I think, yes.

BTW: The desktop file is initially in lowercase, and capitalized after the discussion https://github.com/alacritty/alacritty/pull/3425
So I assume that renaming it will run into some wayland issues.
