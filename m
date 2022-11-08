From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: handle passwords with spaces
Date: Tue, 08 Nov 2022 17:01:49 +0000
Message-ID: <192890.c1307535292@nixpkgs.nixlore.dev>
In-Reply-To: <192890@nixpkgs.nixlore.dev>
References: <192890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192890#issuecomment-1307535292
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, good enough for a bugfix IMHO. Added it to my todo list to find a nicer solution (perhaps we can leave out the argument entirely if we write the values to `override.config.php` before, but not sure). Anyways, might take a while until I get to this.
