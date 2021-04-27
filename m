From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: add support for srt protocol
Date: Tue, 27 Apr 2021 00:57:46 +0000
Message-ID: <116173.c827233729@nixpkgs.nixlore.dev>
In-Reply-To: <116173@nixpkgs.nixlore.dev>
References: <116173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116173#issuecomment-827233729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was going to submit a patch that changes the build inputs of obs-studio from ffmpeg to ffmpeg-full. Would this be better? That works fine.

That would cleanup the package a bit and we could also do this here.

> Maybe we should just be compiling srt into ffmpeg by default? There are going to be applications that need this functionality going forward.

I am not sure if this is needed in the default ffmpeg and if that feature is widely used. ffmpeg is probably pretty big already and we should only include it if it is a common feature expected to work.
