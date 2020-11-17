From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mitmproxy uninstallable in NixOS 20.09
Date: Tue, 17 Nov 2020 19:24:20 +0000
Message-ID: <103992.c729148774@nixpkgs.nixlore.dev>
In-Reply-To: <103992@nixpkgs.nixlore.dev>
References: <103992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103992#issuecomment-729148774
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git bisect points to c2526545844bdbb8347f9d9169a77728bf2bdd73 for when it broke in master, which is a merge commit so will try bisecting further
