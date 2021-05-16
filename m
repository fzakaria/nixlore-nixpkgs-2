From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucap: broken on darwin
Date: Sun, 16 May 2021 15:47:15 +0000
Message-ID: <123160.c841835103@nixpkgs.nixlore.dev>
In-Reply-To: <123160@nixpkgs.nixlore.dev>
References: <123160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123160#issuecomment-841835103
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to indicate `platforms.unix - platforms.darwin`, because that'd be ideal, I think.

I don't see a way to achieve that, either. Using `isBroken` seems fine.
