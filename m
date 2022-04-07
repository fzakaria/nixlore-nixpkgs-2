From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox (all versions): some WebExtensions and first boot landing page crash silently
Date: Thu, 07 Apr 2022 23:13:07 +0000
Message-ID: <167785.c1092291940@nixpkgs.nixlore.dev>
In-Reply-To: <167785@nixpkgs.nixlore.dev>
References: <167785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1092291940
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This can be worked-around by exporting `MOZ_DISABLE_CONTENT_SANDBOX=1`.~

Don't do the above, it was only meant as a north star for looking into this further. See the following comment for real workarounds:

https://github.com/NixOS/nixpkgs/issues/167785#issuecomment-1094133760
