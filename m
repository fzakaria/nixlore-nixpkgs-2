From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Nextcloud notify push daemon
Date: Mon, 03 Apr 2023 10:26:39 +0000
Message-ID: <224258.c1494070588@nixpkgs.nixlore.dev>
In-Reply-To: <224258@nixpkgs.nixlore.dev>
References: <224258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224258#issuecomment-1494070588
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I thought I had tested that. Can you test if it works if you modify the module to drop the `--glob-config '${cfgN.datadir}/config/config.php'` parameters from the script where it executes `${cfg.package}/bin/notify_push`?
