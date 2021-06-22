From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD random video crash
Date: Tue, 22 Jun 2021 11:13:49 +0000
Message-ID: <126771.c865893199@nixpkgs.nixlore.dev>
In-Reply-To: <126771@nixpkgs.nixlore.dev>
References: <126771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126771#issuecomment-865893199
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we did the bump to firmware to enable more hardware :(... reverting isn't a great solution.

Perhaps revert just the `amdgpu/` or even just the files for particular GPU generation(s)?  For example: https://github.com/vcunat/nixpkgs/commit/ab357f64d2c

BTW, some posts in the Arch and Ubuntu threads indicated that reverting firmware didn't help them, so perhaps the interaction is more complex... but you all report it helped, so that's what matters more.
