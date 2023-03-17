From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portunus: fix portunus not only listening on localhost
Date: Fri, 17 Mar 2023 17:05:46 +0000
Message-ID: <221684.c1474143127@nixpkgs.nixlore.dev>
In-Reply-To: <221684@nixpkgs.nixlore.dev>
References: <221684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221684#issuecomment-1474143127
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should close this in favor of #221685 since the existing documentation implies that you could proxy ```http://127.0.0.1:8080/``` and have a working system, but that is not the case, and #221685 makes that clear.
