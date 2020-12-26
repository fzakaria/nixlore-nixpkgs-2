From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sat, 26 Dec 2020 00:13:33 +0000
Message-ID: <101071.c751302238@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#issuecomment-751302238
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I tried it with `build-vm` and it works good (also tried with a gui). I don’t use apparmor much, so only the ping profile was loaded.
As this rebuilds quite a few things, I guess the pr should go into `staging` instead of directly into `master`.
