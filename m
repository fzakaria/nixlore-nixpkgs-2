From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 26 Apr 2021 09:07:23 +0000
Message-ID: <112928.c826655581@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-826655581
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking through the last few months of discussion, it seems the rough consensus is that the performance hit looks acceptable (esp. with the availability of `fastStdenv`), so I think it's reasonable to merge this now.

Further research on how to "eat our cake and have it, too" will still be valuable, of course.
