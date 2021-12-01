From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint: Restoring from backup not working
Date: Wed, 01 Dec 2021 11:33:04 +0000
Message-ID: <116473.c983551609@nixpkgs.nixlore.dev>
In-Reply-To: <116473@nixpkgs.nixlore.dev>
References: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473#issuecomment-983551609
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same error. The user `octoprint` isn't allowed to create a new folder under `/var/lib`.

I don't have a nix way arround this error, but resolved to manually restore the octoprint backup to `/var/lib/octoprint` and fixed the hardcoded paths in config.yaml.
