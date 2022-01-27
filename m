From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib: Use SingleLineStr in systemd unit description option
Date: Thu, 27 Jan 2022 18:10:00 +0000
Message-ID: <157022.c1023505784@nixpkgs.nixlore.dev>
In-Reply-To: <157022@nixpkgs.nixlore.dev>
References: <157022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157022#issuecomment-1023505784
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer a solution where newlines are escaped properly throughout. I guess it doesn't matter much for `description`, but for other options it may. See `man systemd.syntax` for `"\n"`. `\` as line continuation markers also exists but is cosmetic.
