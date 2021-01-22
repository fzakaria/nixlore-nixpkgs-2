From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 22:46:28 +0000
Message-ID: <110473.c765728728@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-765728728
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/flatpak/flatpak-xdg-utils

`The tools in flatpak-xdg-utils are only useful inside a Flatpak sandbox.` Doesn't this mean we *don't* have to package it, since you would install it within the toolbox container?

Edit: reading through now, it seems like maybe there are some commands that are run via the host
