From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd_be crashes in 22.11
Date: Mon, 02 Jan 2023 16:43:32 +0000
Message-ID: <205859.c1369084329@nixpkgs.nixlore.dev>
In-Reply-To: <205859@nixpkgs.nixlore.dev>
References: <205859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205859#issuecomment-1369084329
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[And it looks like](https://github.com/samba-team/samba/blob/master/buildtools/wafsamba/wscript#L39..L42) that we could also tell samba to not use the bundled `talloc`,  but instead to use the one already packeged in NixOS. @kangaroo what do you think, would that be preferable over your patch?
