From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neochat: init at 1.0
Date: Thu, 24 Dec 2020 05:23:16 +0000
Message-ID: <107496.c750747075@nixpkgs.nixlore.dev>
In-Reply-To: <107496@nixpkgs.nixlore.dev>
References: <107496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107496#issuecomment-750747075
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault I just pushed everything, I put it all into this PR since the only thing depending on that library is neochat. Seems to work, but not sure if I missed anything. The icons are missing, and there should be darkmode support (but I can't seem to get it working on non-nixos systems), but not sure if these are neochat bugs.

I get this error on plasma on nixos  on nixpgs-unstable`Cannot mix incompatible Qt library (5.15.0) with this library (5.15.2)` I think this is due to the version bump to plasma/5.15.2 recently as setting QT_PLUGIN_PATH to "" resolves the problem.
