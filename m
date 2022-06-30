From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamerpresenter: use qt6
Date: Thu, 30 Jun 2022 22:29:32 +0000
Message-ID: <179654.c1171737986@nixpkgs.nixlore.dev>
In-Reply-To: <179654@nixpkgs.nixlore.dev>
References: <179654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179654#issuecomment-1171737986
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. In Qt6 I cannot run beamerpresenter with wayland, although I installed qt6.qtwayland. (in xwayland it works)

I don't think installing `qtwayland` globally would help. I added it to `buildInputs`. Can you try again?

> 2. Without installing extra packages for multimedia, the program crashes when it should try to play a video.

Which packages? This is not the case on Qt 5? Do you have a PDF I can try this with?
