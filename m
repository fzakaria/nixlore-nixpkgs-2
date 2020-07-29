From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Wed, 29 Jul 2020 00:41:59 +0000
Message-ID: <94108.c665365529@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-665365529
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite what the documentation says, the lack of a reference to them basically proves they are not actually used by our build. I don't see how this PR can cause any new problems due to missing dependencies (unless they are needed for Darwin), because those dependencies are already missing from the build output.

Perhaps some configure flags or something else should be added to cause the build to actually make use of those dependencies, but that can be done in a different PR.
