From: "kero0" <kero0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: init at 21.09.1
Date: Tue, 28 Sep 2021 12:54:23 +0000
Message-ID: <139738.c929181491@nixpkgs.nixlore.dev>
In-Reply-To: <139738@nixpkgs.nixlore.dev>
References: <139738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139738#issuecomment-929181491
X-GitHub-Login: kero0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be wrong on this but I had made a timeshift package for myself a while ago and ran into some issues. I think that timeshift refuses to launch if you don't have cron, so you may need to add `services.cron.enable = true`. And timeshift segfaults if you don't at least have a valid empty json config file in `/etc/timeshift/timeshift.json`
