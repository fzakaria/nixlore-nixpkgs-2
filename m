From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC ffmpeg fails when called by jellyfin but works as user
Date: Thu, 05 Dec 2024 21:28:21 +0000
Message-ID: <141298.c2521491846@nixpkgs.nixlore.dev>
In-Reply-To: <141298@nixpkgs.nixlore.dev>
References: <141298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141298#issuecomment-2521491846
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be sure that it is "the exact same issue", could you post the relevant parts of logs (both the Jellyfin log, and the individual FFmpeg invocation logs)?

Yes you are right, I might have been getting ahead of myself by saying it is the same issue. Mostly just meant my issue follows the same formula of `ffmpeg` not having access under the `jellyfin` service whereas normal and root users do have it and I could run the exact same `ffmpeg` commands with those users successfully whereas it failed with permission issues under the `jellyfin` service.

I will re-enable the standard `jellyfin` service definition and post the logs in a few days time!
