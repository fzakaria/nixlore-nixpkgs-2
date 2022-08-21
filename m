From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache module can't do ip-based VirtualHosts
Date: Sun, 21 Aug 2022 00:32:02 +0000
Message-ID: <187645.c1221436941@nixpkgs.nixlore.dev>
In-Reply-To: <187645@nixpkgs.nixlore.dev>
References: <187645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187645#issuecomment-1221436941
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specify a `listen` on each virtual host and this will allow you to bind to multiple ip addresses, across multiple virtual hosts if desired, to the same port. I used to do this all the time.
