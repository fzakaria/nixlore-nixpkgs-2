From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: rename "enableSystemd" to "withSystemd"
Date: Fri, 09 Jun 2023 12:23:31 +0000
Message-ID: <234463.c1584490289@nixpkgs.nixlore.dev>
In-Reply-To: <234463@nixpkgs.nixlore.dev>
References: <234463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234463#issuecomment-1584490289
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is mess. And my experience with trying to put stuff into policy before actually implementing that policy is non-satisfactory (#175650). Instead, I find it much much more effective to actually do things first (e.g #208962).

So let me suggest again that we keep the scope of the project small for now -- just make `systemd` flags uniform.
