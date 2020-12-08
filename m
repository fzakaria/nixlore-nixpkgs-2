From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Tue, 08 Dec 2020 12:55:23 +0000
Message-ID: <103225.c740602555@nixpkgs.nixlore.dev>
In-Reply-To: <103225@nixpkgs.nixlore.dev>
References: <103225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225#issuecomment-740602555
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The impact on closure size is zero.  Applications only depend on the pulseaudio *libraries* (`libpulseaudio`), while this is another package providing the pulseaudio *server* (`pulseaudio-hsphfpd`).  We already have another server version called `pulseaudioFull`.  The default server package is `pulseaudio`.
