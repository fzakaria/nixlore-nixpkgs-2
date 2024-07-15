From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pixelfed nixos module can't serve images
Date: Mon, 15 Jul 2024 14:44:32 +0000
Message-ID: <235147.c2228676905@nixpkgs.nixlore.dev>
In-Reply-To: <235147@nixpkgs.nixlore.dev>
References: <235147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235147#issuecomment-2228676905
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May confirm, that this still reproduces on v0.11.13.

I am new to hosting Pixelfed, so the following might not come as a surprise for some, but restarting `pixelfed-data-setup.service` manually solves the problem.

I have a kinda untouched Pixelfed instance running and can help debugging with that one. Do let me know, in case you'd need or want help, @RaitoBezarius.
