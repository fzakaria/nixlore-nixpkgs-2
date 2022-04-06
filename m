From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium coredump on wayland screenshare
Date: Wed, 06 Apr 2022 20:30:27 +0000
Message-ID: <167526.c1090759415@nixpkgs.nixlore.dev>
In-Reply-To: <167526@nixpkgs.nixlore.dev>
References: <167526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167526#issuecomment-1090759415
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did screen sharing work before / is that crash (segmentation fault) new? And do you know since which version it stopped working?

So far screen sharing did never work reliably and there have been frequent regressions: https://github.com/NixOS/nixpkgs/issues/91218 (I've fixed it twice on my test setup but I've given up since then).

We might want to close this issue in favor of https://github.com/NixOS/nixpkgs/issues/91218 to keep the discussion in one place.
