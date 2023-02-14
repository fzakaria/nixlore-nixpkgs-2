From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Tue, 14 Feb 2023 18:58:09 +0000
Message-ID: <215551.c1430232379@nixpkgs.nixlore.dev>
In-Reply-To: <215551@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#issuecomment-1430232379
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that there's not much cases in nixpkgs where we track the commit in place of version/tag. [ncmpcpp](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/ncmpcpp/default.nix) for example, is still on version from 2021, just because the upstream does not tag new changes (latest commit on master branch from Dec 31 2022). 

I would suggest to init blkhash at 0.6.1 without darwin support and if it's going to be merged, just add darwin support after weekend.

If it's not merged yet, and I highly believe it won't :) then we will modify this PR to point at newer version.
What do you think?
