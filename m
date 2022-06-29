From: "abiosoft" <abiosoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Wed, 29 Jun 2022 20:23:46 +0000
Message-ID: <179522.c1170458522@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#issuecomment-1170458522
X-GitHub-Login: abiosoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some new developments, after getting feedback upstream in Lima I discovered there is indeed a way around this without requiring the unwrapped version of Lima. 

I have successfully tested it and can make a new release.

However, Qemu will now be required as a BinPath https://github.com/abiosoft/colima/blob/e95ba809ddd33f652f6ba49a31f79e5385760e89/default.nix#L15.
