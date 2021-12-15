From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: 3.4.3 -> 3.5.0
Date: Wed, 15 Dec 2021 20:12:41 +0000
Message-ID: <147742.c995178116@nixpkgs.nixlore.dev>
In-Reply-To: <147742@nixpkgs.nixlore.dev>
References: <147742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147742#issuecomment-995178116
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd stick to the MPLSETUPCFG approach, because it won't break things like poetry2nix that may want to build an older version.
