From: "yellowgh0st" <yellowgh0st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: crash loop on start inside vmware guest
Date: Thu, 07 Oct 2021 09:18:39 +0000
Message-ID: <140513.c937609410@nixpkgs.nixlore.dev>
In-Reply-To: <140513@nixpkgs.nixlore.dev>
References: <140513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140513#issuecomment-937609410
X-GitHub-Login: yellowgh0st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidarmstronglewis No, it's real HW. First boot is always OK, then after messing with UI something goes wrong and greeter perhaps crashes. There's blinking wingpanel + tty for some time. Imho it might be related to some of the helper services?

In journalctl there's just lightdm greeter core dump :/
