From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GlamorousToolkit package
Date: Sun, 06 Aug 2023 02:15:31 +0000
Message-ID: <240139.c1666680456@nixpkgs.nixlore.dev>
In-Reply-To: <240139@nixpkgs.nixlore.dev>
References: <240139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240139#issuecomment-1666680456
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the platforms value should be a list, instead of a string, i.e.:
> 
> ```
>     platforms = [ "x86_64-linux" ];
> ```

That's right. I haven't noticed.

> 
> You've just approved this, I believe I should commit this change, but please let me know what you think.
