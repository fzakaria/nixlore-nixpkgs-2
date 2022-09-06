From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riff: init at 1.0.0
Date: Tue, 06 Sep 2022 20:14:04 +0000
Message-ID: <190026.r1098186790@nixpkgs.nixlore.dev>
In-Reply-To: <190026@nixpkgs.nixlore.dev>
References: <190026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190026#pullrequestreview-1098186790
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this would be the best way to solve the telemetry problem.  It avoids patching (which makes maintenance harder), and only changes the default, so people can still manually opt in by setting `RIFF_DISABLE_TELEMETRY=0`.
