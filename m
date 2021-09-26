From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 3.7.1 -> 1.0.0
Date: Sun, 26 Sep 2021 02:06:18 +0000
Message-ID: <139492.c927214439@nixpkgs.nixlore.dev>
In-Reply-To: <139492@nixpkgs.nixlore.dev>
References: <139492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139492#issuecomment-927214439
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updater just runs the official update script (https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/plexamp/update-plexamp.sh), and then creates a PR if there's a diff. Looks like there's a bug in that script.
