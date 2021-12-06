From: "matthiasdv" <matthiasdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC ffmpeg fails when called by jellyfin but works as user
Date: Mon, 06 Dec 2021 22:06:02 +0000
Message-ID: <141298.c987276594@nixpkgs.nixlore.dev>
In-Reply-To: <141298@nixpkgs.nixlore.dev>
References: <141298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141298#issuecomment-987276594
X-GitHub-Login: matthiasdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue on my Intel Coffee Lake machine too. Can confirm the options work on Intel / VAAPI. I created an upstream issue and PR to get some eyes on this: 

https://github.com/jellyfin/jellyfin/issues/6952
https://github.com/jellyfin/jellyfin/pull/6953
