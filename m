From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scheherazade-new: init at 3.000
Date: Sun, 08 Nov 2020 11:16:59 +0000
Message-ID: <103117.c723562783@nixpkgs.nixlore.dev>
In-Reply-To: <103117@nixpkgs.nixlore.dev>
References: <103117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103117#issuecomment-723562783
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I suspect that given that this font has entirely new metrics and a new name, you _might_ be better off packaging this separately as a new package - from the homepage:

> #### Why the name change? Why is this now called Scheherazade New?
> Scheherazade has been around for many years. Over the years people have complained about the small size of the font in comparison to other fonts. We have completely resized the glyphs in Scheherazade New. If we had kept the same name, the layout of all existing documents would be affected. Thus, this name change allows users to keep using Scheherazade for older documents, but they can begin using Scheherazade New for new documents."

What do you think?
