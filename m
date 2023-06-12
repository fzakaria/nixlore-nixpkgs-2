From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Mon, 12 Jun 2023 08:37:42 +0000
Message-ID: <236655.r1474360738@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#pullrequestreview-1474360738
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I don't want to pass the whole ~/.config since some apps store credentials here. Requiring /run/current-system is strange. Maybe there are some impure parts?

Yes, completely agree with that.
Yeah, I have qt plugins installed as global packages, they are picked up from `/run/current-system`.

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
