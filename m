From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Thu, 04 Mar 2021 10:12:11 +0000
Message-ID: <106008.c790499023@nixpkgs.nixlore.dev>
In-Reply-To: <106008@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#issuecomment-790499023
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ambroisie The service runs using `DynamicUser`, i.e. systemd automatically (and nondeterministically) assigns a uid to the service. Where would you need to make permission adjustments? The service automatically makes the `settings.MusicFolder` directory accessible to navidrome.
