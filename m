From: "aagonzalezm" <aagonzalezm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome language & locale settings are not applied
Date: Thu, 19 May 2022 15:55:01 +0000
Message-ID: <166913.c1131900023@nixpkgs.nixlore.dev>
In-Reply-To: <166913@nixpkgs.nixlore.dev>
References: <166913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166913#issuecomment-1131900023
X-GitHub-Login: aagonzalezm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. The difference is I did not add anything to the supported locales list, the default is "all", so changing shouldn't be a problem yet, I could only change the locale by changing the default in my configuration.nix. This problem I only have it with GNOME, when I was using KDE I didn't have any problems.
