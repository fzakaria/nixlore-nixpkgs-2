From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg 4.4.2 -> 4.4.3
Date: Wed, 07 Dec 2022 14:34:51 +0000
Message-ID: <204998.c1341057072@nixpkgs.nixlore.dev>
In-Reply-To: <204998@nixpkgs.nixlore.dev>
References: <204998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204998#issuecomment-1341057072
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please always link the changelog on version bumps to the commit message, makes it easier to review.

https://github.com/FFmpeg/FFmpeg/blob/n4.4.3/Changelog

> Removed patch because it does not build with it anymore.

likely due to

> - configure: extend SDL check to accept all 2.x versions
