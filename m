From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riff: init at 1.0.0
Date: Tue, 06 Sep 2022 18:56:32 +0000
Message-ID: <190026.c1238534413@nixpkgs.nixlore.dev>
In-Reply-To: <190026@nixpkgs.nixlore.dev>
References: <190026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190026#issuecomment-1238534413
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @figsoda Telemetry isn't enabled/disabled during build but rather on a per-command basis in the tool itself.

We could still disable it by default with a patch or wrapper, and I think it would be worth doing so.  As a distro we have a responsibility to our users, and making telemetry opt-in for them where we can is a nice thing to do for them.
