From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wg-quick doesn't work with systemd-resolved
Date: Sun, 26 Sep 2021 11:34:41 +0000
Message-ID: <139526.c927289852@nixpkgs.nixlore.dev>
In-Reply-To: <139526@nixpkgs.nixlore.dev>
References: <139526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139526#issuecomment-927289852
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, maybe I wasn't clear enough. systemd-resolved has its own ``resolvconf`` implementation, it's just not in the path of ``wg-quick``. I tried locally by removing openresolv and adding systemd to the PATH of wg-tools and it works fine.
