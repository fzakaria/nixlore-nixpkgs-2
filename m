From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add programs.smartctl.enable option
Date: Mon, 25 Jul 2022 15:02:18 +0000
Message-ID: <182824.c1194168192@nixpkgs.nixlore.dev>
In-Reply-To: <182824@nixpkgs.nixlore.dev>
References: <182824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182824#issuecomment-1194168192
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Can you provide examples of distributions where this is implemented?

Not right now. From prior experience, this type of thing is out of scope from most FHS distributions. (AFAIR, they just tell users to manually tweak permission bits on existing package files.)

> It seems of quite niche use.

Perhaps. But it seems to be needed for https://gallery.munin-monitoring.org/plugins/munin-2.0/hddtemp_smartctl/ and https://github.com/prometheus-community/node-exporter-textfile-collector-scripts/blob/master/smartmon.py. (Those two I've had first hand experience with.)

>Also the SUID approach is inherently less secure than adding a rule to security.sudo.extraRules.

Why? (I'm here to learn.)

>Is it really needed in nixpkgs?

That's what I'm asking the community. I don't have strong opinion.
