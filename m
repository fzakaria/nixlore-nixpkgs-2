From: "dtgagnon" <dtgagnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv provides no security boundary for bottles
Date: Fri, 21 Feb 2025 16:18:07 +0000
Message-ID: <236590.c2674981743@nixpkgs.nixlore.dev>
In-Reply-To: <236590@nixpkgs.nixlore.dev>
References: <236590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236590#issuecomment-2674981743
X-GitHub-Login: dtgagnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the lack of sand-boxing, that bottles is expecting to find, lead to any known issues with running applications using it?

I have been finding it remarkably difficult to successfully run windows apps, even the ones with install scripts provided in the GUI, using the wrapped version from nixpkgs (pkgs.bottles).

Is it generally advisable to use Flatpak instead for bottles?
