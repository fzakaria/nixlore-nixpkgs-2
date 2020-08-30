From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No internet via IPv6 in containers
Date: Sun, 30 Aug 2020 17:21:35 +0000
Message-ID: <96566.c683446737@nixpkgs.nixlore.dev>
In-Reply-To: <96566@nixpkgs.nixlore.dev>
References: <96566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96566#issuecomment-683446737
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NAT module seems to only configure v4 NAT. If you want to use v6 NAT you'll probably have to configure it yourself I'm afraid.
