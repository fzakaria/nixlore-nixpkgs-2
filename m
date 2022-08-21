From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache module can't do ip-based VirtualHosts
Date: Sun, 21 Aug 2022 19:08:21 +0000
Message-ID: <187645.c1221603649@nixpkgs.nixlore.dev>
In-Reply-To: <187645@nixpkgs.nixlore.dev>
References: <187645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187645#issuecomment-1221603649
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble understanding this. As far as I can recall `apache` doesn't allow this - it has nothing to do with this NixOS module. Once you mention a specific ip address:port for one virtual host you have to mention a specific ip address for all virtual hosts.

Can you please post the *valid* `apache` configuration you would write if you weren't using NixOS? Stick to ipv4 only to keep things simple please.
