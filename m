From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] KDE-frameworks: 5.85 -> 5.86
Date: Thu, 23 Sep 2021 21:28:36 +0000
Message-ID: <137669.c926175124@nixpkgs.nixlore.dev>
In-Reply-To: <137669@nixpkgs.nixlore.dev>
References: <137669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137669#issuecomment-926175124
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliasp `util-linux` was added in a6ca3bcfeb89e0ade1dea615fbfcb010135950a1 from the previous PR (linked in description), although I didn't handle the optional dependencies you mentioned. I've no idea about `kded` though, it seems there's a good change of it already depending indirectly on `kio`. I may investigate a little better what depends on what here, maybe some superfluous dependency somewhere is creating the loop.
