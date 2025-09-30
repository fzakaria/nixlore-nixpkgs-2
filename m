From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons.setupHook: enable parallel builds by default
Date: Tue, 30 Sep 2025 19:39:21 +0000
Message-ID: <198704.c3353546109@nixpkgs.nixlore.dev>
In-Reply-To: <198704@nixpkgs.nixlore.dev>
References: <198704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198704#issuecomment-3353546109
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just going to close this one out due to unclear benefit for a rather small set of packages and difficulty in reliably testing that this isn't introducing flakiness.

Number of packages directly depending on scons is dwindling so this matters less over time.
