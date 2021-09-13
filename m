From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] X11 fractional scaling patch for gnome-control-center and mutter #137549
Date: Mon, 13 Sep 2021 14:21:11 +0000
Message-ID: <137556.c918243831@nixpkgs.nixlore.dev>
In-Reply-To: <137556@nixpkgs.nixlore.dev>
References: <137556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137556#issuecomment-918243831
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, we are sceptical to third-party patches. They are not vetted by upstream and we have pretty vanilla GNOME – it might not cause any side effects on Ubuntu’s heavily patched GNOME but that might only be because they also have some other patch that we lack. Also it looks like the patches are from 2019, that is another red flag – why have not they been upstreamed yet? Lastly, extra patches add more maintenance load – who will update them for the upcoming GNOME 41?
