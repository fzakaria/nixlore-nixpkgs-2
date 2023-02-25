From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] ffmpeg-5: fix Vulkan builds
Date: Sat, 25 Feb 2023 19:10:11 +0000
Message-ID: <218281.c1445184706@nixpkgs.nixlore.dev>
In-Reply-To: <218281@nixpkgs.nixlore.dev>
References: <218281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218281#issuecomment-1445184706
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabianhjr lots of packages that aren't compatible I imagine. Some packages even depend on features that are already deprecated in ffmpeg_4.

We'd probably need a hydra jobset and then put all newly failing packages back to ffmpeg_4.

If you're motivated to do that, go ahead!
