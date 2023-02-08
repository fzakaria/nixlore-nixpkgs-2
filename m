From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soundfile: Fix build on darwin
Date: Wed, 08 Feb 2023 08:21:59 +0000
Message-ID: <215240.c1422208703@nixpkgs.nixlore.dev>
In-Reply-To: <215240@nixpkgs.nixlore.dev>
References: <215240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215240#issuecomment-1422208703
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just added `export PYSOUNDFILE_ARCHITECTURE=x86_64` to fix this issue on master. Could you please remove my lines once the PR is merged upstream? Thanks!
