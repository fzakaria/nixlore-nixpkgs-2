From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 24 Jan 2022 16:54:44 +0000
Message-ID: <102547.c1020314175@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1020314175
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [coupled streams examples](https://gitlab.freedesktop.org/pipewire/pipewire/-/wikis/Virtual-Devices#coupled-streams) mention that you can specify and `args."capture.props"."node.target"` and `args."capture.props"."audio.position"`, not sure if that is aliased to `args."sink.props".*`.

I'm doing that with a filter-chain service running rnnoise and it's working great: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-953765041
