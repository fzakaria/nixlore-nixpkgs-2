From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: default to ffmpeg_4
Date: Fri, 12 Jun 2020 07:59:47 +0000
Message-ID: <89264.c643132482@nixpkgs.nixlore.dev>
In-Reply-To: <89264@nixpkgs.nixlore.dev>
References: <89264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89264#issuecomment-643132482
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell, r128gain works with ffmpeg 4. Should we change it ourselves back when we update our packages?

If you've meant that you should do that in a separate PR then yes, but I don't want to do include this change in this PR. The goal is to reduce the scope as much as possible as it's hard  enough to get such a change in Nixpkgs (not to mention the amount of time it took _me_ to `s/ffmpeg/ffmpeg_3/g` in all the files in a way that ofborg won't detect changes).

The general idea, is that when a package maintainer will come to edit their package expression, it will hopefully come to their attention that they use an old version of ffmpeg as an input.
