From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] home-assistant dependencies
Date: Tue, 02 Feb 2021 15:46:25 +0000
Message-ID: <111661.c771728968@nixpkgs.nixlore.dev>
In-Reply-To: <111661@nixpkgs.nixlore.dev>
References: <111661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111661#issuecomment-771728968
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The octoprint build was broken on master, due to a version constraint for `watchdog==0.10.4`, and additionally on this branch due to `emoji==0.6.0`. Awesome version constraints ignore infrastructure. Kudos to the octoprint maintainers!
