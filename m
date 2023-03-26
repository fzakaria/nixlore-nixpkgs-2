From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] curl: fix noproxy tailmatch issue
Date: Sun, 26 Mar 2023 14:28:45 +0000
Message-ID: <222919.rc1148568256@nixpkgs.nixlore.dev>
In-Reply-To: <222919@nixpkgs.nixlore.dev>
References: <222919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222919#discussion_r1148568256
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/7.85.0-noproxy-tailmatch.patch b/pkgs/tools/networking/curl/7.85.0-noproxy-tailmatch.patch

This should probably be `7.87.0-noproxy-tailmatch.patch`, since this the release this fix is taken from. The regression came up in 7.86.0, so I'm not sure where you take 7.85.0 from.
