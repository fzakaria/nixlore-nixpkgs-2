From: "underscore-j" <underscore-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC 2.6.6 crashes when opening file chooser (no GSettings schemas)
Date: Thu, 10 Mar 2022 10:12:52 +0000
Message-ID: <163482.c1063886436@nixpkgs.nixlore.dev>
In-Reply-To: <163482@nixpkgs.nixlore.dev>
References: <163482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163482#issuecomment-1063886436
X-GitHub-Login: underscore-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two settings are related: styles adwaita and adwaita-dark require "gnome", other styles require "gtk2".
If you try to only change one, you get an error.
