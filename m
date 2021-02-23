From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: Add patch for db_key_base length bug, fix descriptions
Date: Tue, 23 Feb 2021 08:26:23 +0000
Message-ID: <113201.c784000527@nixpkgs.nixlore.dev>
In-Reply-To: <113201@nixpkgs.nixlore.dev>
References: <113201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113201#issuecomment-784000527
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rmcgibbo Aha, yeah, 5 minutes is pretty short. The `webpack` build part of `gitlab-assets` is silent and usually takes a few minutes. I've seen other build scripts only print on error, too - `webkitgtk` does this iirc, and that's a pretty hefty build.
