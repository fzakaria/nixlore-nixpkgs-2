From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Intel OneVPL-intel-gpu
Date: Thu, 17 Aug 2023 18:08:46 +0000
Message-ID: <249596.c1682740386@nixpkgs.nixlore.dev>
In-Reply-To: <249596@nixpkgs.nixlore.dev>
References: <249596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249596#issuecomment-1682740386
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I would still like to make progress on my PR, but last time I tried to verify my package, I couldn't get ffmpeg rebuilt with the necessary flags. So while I think my onevpl package is correct, I couldn't verify with a consuming application like ffmpeg

I also am concerned about the lack of upgrade path for older CPUs because I think the configure flags for ffmpeg are in conflict. That could mean supporting two builds of ffmpeg
