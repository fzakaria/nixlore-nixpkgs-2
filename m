From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: Don't look for plugins in the store path
Date: Thu, 22 Dec 2022 16:45:31 +0000
Message-ID: <171126.c1363086855@nixpkgs.nixlore.dev>
In-Reply-To: <171126@nixpkgs.nixlore.dev>
References: <171126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171126#issuecomment-1363086855
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the feeling this should be really a parameter in the `rabbitmq-server` derivation or CLI tooling.
It's not easy to provide one defaults for everyone without any recourse to override it.
