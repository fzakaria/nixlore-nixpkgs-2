From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] varnish: bump, add patches for CVE-2021-36740
Date: Mon, 26 Jul 2021 01:52:07 +0000
Message-ID: <131512.c886312673@nixpkgs.nixlore.dev>
In-Reply-To: <131512@nixpkgs.nixlore.dev>
References: <131512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131512#issuecomment-886312673
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this.

However, I'd prefer not having these old unsupported releases around, so I created #131537

For 21.05, we should probably add this patch especially since `varnish` defaults to `varnish63` there.
