From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting XAUTHORITY breaks wrappers
Date: Thu, 22 Jun 2023 11:16:52 +0000
Message-ID: <239054.c1602462187@nixpkgs.nixlore.dev>
In-Reply-To: <239054@nixpkgs.nixlore.dev>
References: <239054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239054#issuecomment-1602462187
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have two options - either we forward it to a well-known location and force XAUTHORITY to that in the container, or we pass XAUTHORITY through as-is, but add an explicit bind mount for it.
