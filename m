From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.geojson: unmark as broken
Date: Thu, 18 Jun 2020 12:11:34 +0000
Message-ID: <90677.c645976941@nixpkgs.nixlore.dev>
In-Reply-To: <90677@nixpkgs.nixlore.dev>
References: <90677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90677#issuecomment-645976941
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace @Profpatsch I see your points here, especially the one about Hydra resource usage.

Still I want to emphasize that by fixing the problem on my side (e.g. by `markUnbroken` in my own repo), it becomes less likely for me to contribute upstream. As a low volume contributor I'm often in the situation where I ask myself wether it's worth it to create a completely different patch when the problem is already fixed on my side.
