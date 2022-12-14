From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: add package option
Date: Wed, 14 Dec 2022 09:50:50 +0000
Message-ID: <205895.c1350754319@nixpkgs.nixlore.dev>
In-Reply-To: <205895@nixpkgs.nixlore.dev>
References: <205895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205895#issuecomment-1350754319
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar overlays work, but are awkward. I prefer a solution that is kept near the service it's affecting, rather than some overlay in some separate file in different section of the configuration. This makes to configuration cleaner and more readable., so I prefer it.
