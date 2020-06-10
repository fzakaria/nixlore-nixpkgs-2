From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 10 Jun 2020 17:46:55 +0000
Message-ID: <90058.c642161695@nixpkgs.nixlore.dev>
In-Reply-To: <90058@nixpkgs.nixlore.dev>
References: <90058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90058#issuecomment-642161695
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most NixOS tests won't evaluate, due to
> aiohttp-3.6.2 not supported for interpreter python3.8

@FRidh: it's due to your switching the default python, most likely.  Can you have a look at this?
