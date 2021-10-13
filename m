From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome ISO: limit exceeded
Date: Wed, 13 Oct 2021 15:42:35 +0000
Message-ID: <141521.c942434032@nixpkgs.nixlore.dev>
In-Reply-To: <141521@nixpkgs.nixlore.dev>
References: <141521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141521#issuecomment-942434032
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally think we could make the limit a bit higher for a few special jobs (including graphical ISOs), but I don't know if it's even configurable that way.  Generally the restriction seems good, as space in cache.nixos.org costs quite some money.  (EDIT: I mean the S3 that's behind the Fastly cache layer.)
