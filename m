From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DejaVu fonts take priority on Noto Color Emoji
Date: Tue, 21 Jun 2022 18:30:45 +0000
Message-ID: <172412.c1162163648@nixpkgs.nixlore.dev>
In-Reply-To: <172412@nixpkgs.nixlore.dev>
References: <172412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172412#issuecomment-1162163648
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my part, I cannot reproduce with `pango-view --text="😏😇" --font=monospace`, but I cannot get it to display DejaVu with `pango-view --text="😏😇" --font='DejaVu Sans'` either, so it may not be a valid test.

I have seen emoji issues in Firefox too, it usually does not fallback to DejaVu tho, but something the website defines (e.g. [emojipicker.com](https://emojipicker.com/))
