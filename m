From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_5: 5.1 -> 5.1.1
Date: Thu, 01 Sep 2022 12:32:20 +0000
Message-ID: <189170.c1234216176@nixpkgs.nixlore.dev>
In-Reply-To: <189170@nixpkgs.nixlore.dev>
References: <189170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189170#issuecomment-1234216176
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`obs-studio-plugins.obs-ndi` build failure uncovers a problem:

`obs-studio-plugins.obs-ndi` depends on `ndi`. `ndi` is marked to not build at hydraPlatforms.
Shouldn't `obs-studio-plugins.obs-ndi` inherit the hydraPlatform limitation (just as broken does) because it is a dependency?

As a workaround: I can mark hydraPlatform at `obs-studio-plugins.obs-ndi` too.
