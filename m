From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint: Restoring from backup not working
Date: Sun, 19 Jun 2022 08:00:47 +0000
Message-ID: <116473.c1159647542@nixpkgs.nixlore.dev>
In-Reply-To: <116473@nixpkgs.nixlore.dev>
References: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473#issuecomment-1159647542
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7FM why do you create a `state` dir inside the `base` dir?
This way, it will create the `state` dir in `/var/lib/octoprint/octoprint` 

If at all, this is an octoprint issue, since it tries to move the octoprint folder to a new temporary directory, where it doesn't (and IMO shouldn't) have access.
