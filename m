From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-desktop crashes on startup
Date: Thu, 24 Jun 2021 22:19:55 +0000
Message-ID: <127324.c867990804@nixpkgs.nixlore.dev>
In-Reply-To: <127324@nixpkgs.nixlore.dev>
References: <127324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127324#issuecomment-867990804
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I finally switched to NixOS 21.05 myself, and also experienced a segfault when starting `nextcloud`. However, `rm -rf ~/.cache/Nextcloud` fixed it for me.
