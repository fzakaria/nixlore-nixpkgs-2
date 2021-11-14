From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.video-thumbextractor: update to unstable and switch to ffmpeg_4
Date: Sun, 14 Nov 2021 00:54:20 +0000
Message-ID: <123881.r805415325@nixpkgs.nixlore.dev>
In-Reply-To: <123881@nixpkgs.nixlore.dev>
References: <123881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123881#pullrequestreview-805415325
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I am going to merge this.

The commit this one points explicitly recommends FFMPEG 4 (https://github.com/wandenberg/nginx-video-thumbextractor-module/commit/92b80642538eec4cfc98114dec5917b8d820e912), and if this breaks something I think someone can open an issue later once this lands on `master`.

As it if right now, this is a possible security issue (specially in something as `nginx`), and nobody seems to have the structure to test it locally.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
