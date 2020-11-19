From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rav1e: 0.3.4 -> 0.4.0-alpha // ffmpeg-full: re-enable rav1e
Date: Thu, 19 Nov 2020 11:37:57 +0000
Message-ID: <104122.r534338735@nixpkgs.nixlore.dev>
In-Reply-To: <104122@nixpkgs.nixlore.dev>
References: <104122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104122#pullrequestreview-534338735
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

When I first tried to build it one of the tests failed but the next three builds where fine. Seems like there is some nondeterminism but the chances of that causing a build failure are hopefully pretty low. If this causes problems on Hydra we'll have to disable it in ffmpeg-full, again.

Reviewed-by: primeos <primeos@users.noreply.github.com>
