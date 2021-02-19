From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failed to start bluetooth service
Date: Fri, 19 Feb 2021 15:32:34 +0000
Message-ID: <113694.c782150558@nixpkgs.nixlore.dev>
In-Reply-To: <113694@nixpkgs.nixlore.dev>
References: <113694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113694#issuecomment-782150558
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the `bluetooth.service.d/overrides.conf` file is bad. `'-f /etc/bluetooth/main.conf'` should be unquoted.

cc @andir @eelco @flokli @kloenk (listed as maintainers of systemd)
