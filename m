From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: load default VapourSynth plugins
Date: Fri, 28 May 2021 23:50:45 +0000
Message-ID: <124689.c850727568@nixpkgs.nixlore.dev>
In-Reply-To: <124689@nixpkgs.nixlore.dev>
References: <124689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124689#issuecomment-850727568
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadeokondrak, I figured it out! It's totally my fault. Your comment got me looking at the vapoursynth source where I saw the `SystemPluginDir` setting...and I realized I had an ancient `vapoursynth.conf` overriding it. Classic 🤦
Sorry for the ping!
