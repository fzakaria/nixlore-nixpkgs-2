From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: disable network access
Date: Sat, 15 Jan 2022 21:26:36 +0000
Message-ID: <155142.c1013756603@nixpkgs.nixlore.dev>
In-Reply-To: <155142@nixpkgs.nixlore.dev>
References: <155142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155142#issuecomment-1013756603
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you able to file a PR upstream to introduce this change as well? Ideally we could replace our `systemd.services.thermald` definition with `systemd.packages = [ pkgs.thermald ];` as well. Are you familiar with using upstream service units in NixOS?

What do you think?
