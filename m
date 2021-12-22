From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online is not waiting for a connection to be ready
Date: Wed, 22 Dec 2021 19:18:10 +0000
Message-ID: <133063.c999807497@nixpkgs.nixlore.dev>
In-Reply-To: <133063@nixpkgs.nixlore.dev>
References: <133063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133063#issuecomment-999807497
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I paid attention to this ticket encountering the opposite problem: on my laptop, the default `nm-online -s` hangs for 30 seconds on `nixos-rebuild switch`.

Although, following the docs, it must return immediately if NetworkManager is up and running. Irregardless of the current connectivity status. 

Removing `-s` solved it too.
