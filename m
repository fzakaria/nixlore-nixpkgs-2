From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarge: (0.1.7 -> 0.1.7.post1). Fix octoprint on raspberry (aarch64-linux)
Date: Mon, 03 Jan 2022 18:18:55 +0000
Message-ID: <152268.c1004269779@nixpkgs.nixlore.dev>
In-Reply-To: <152268@nixpkgs.nixlore.dev>
References: <152268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152268#issuecomment-1004269779
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Please follow the commit message guidelines (there should be a single commit titled `python3Packages.sarge: 0.1.7 -> 0.1.7.post1`).
2. I'd prefer to disable the two tests entirely.  Increasing the timeout just means it will fail less often; but it's still flaky.
