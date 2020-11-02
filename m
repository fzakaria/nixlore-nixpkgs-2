From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Mon, 02 Nov 2020 17:57:51 +0000
Message-ID: <98299.c720631228@nixpkgs.nixlore.dev>
In-Reply-To: <98299@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#issuecomment-720631228
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set `systemd.package` in your NixOS config to avoid rebuilding the world.

It just means that packages will still link to the systemd without homed; but I think this is fine enough for testing.

 But I agree that I do not see too much harm in merging this.   Though we had similar discussions about `portabled` and people disagreed with me and that was also removed from the package because it did not work.
