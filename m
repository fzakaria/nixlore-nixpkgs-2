From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Mon, 08 Apr 2024 18:52:19 +0000
Message-ID: <130882.c2043452370@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-2043452370
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora Both the options and having `sound.enable = true` are required on my machine, but no manual running of `alsactl init`.

~On a separate note, apparently the option for SND_SOC_RT1308 was removed again between 6.1.76 and 6.1.82 (or I overlooked something in the first place), so I'm upstreaming it here: https://github.com/NixOS/nixpkgs/pull/302651~
