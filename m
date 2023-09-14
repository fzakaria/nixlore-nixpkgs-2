From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libglvnd: 1.6.0 -> 1.7.0
Date: Thu, 14 Sep 2023 18:40:07 +0000
Message-ID: <255024.c1719957397@nixpkgs.nixlore.dev>
In-Reply-To: <255024@nixpkgs.nixlore.dev>
References: <255024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255024#issuecomment-1719957397
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that darwin never had the required assembly for full support and that was made explicit in the build a few months ago, added `badPlatforms` with a link to an active merge request for future updates.

https://gitlab.freedesktop.org/glvnd/libglvnd/-/merge_requests/281
