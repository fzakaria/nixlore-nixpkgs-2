From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 06 Dec 2022 21:06:17 +0000
Message-ID: <204713.c1340005354@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#issuecomment-1340005354
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's also probably better to use the upstream service units and patch in the correct paths. You can still do something like `systemd.services.mdcheck_start.environment.MDADM_CHECK_DURATION = cfg.checkDuration`, because NixOS will add that as a drop-in unit, which should override the env variable from the upstream unit.

👍
