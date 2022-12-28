From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-flashback: fix crash on start due to not finding .desktops
Date: Wed, 28 Dec 2022 19:02:29 +0000
Message-ID: <208060.c1366858866@nixpkgs.nixlore.dev>
In-Reply-To: <208060@nixpkgs.nixlore.dev>
References: <208060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208060#issuecomment-1366858866
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then it is probably better to ignore it since ibus needs to be configured to be useable, and adding an non-configured ibus might shadow the configured one from the NixOS module.
