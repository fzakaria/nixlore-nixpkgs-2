From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossia-score: init at 3.1.11
Date: Tue, 24 Oct 2023 22:40:12 +0000
Message-ID: <174802.c1778160717@nixpkgs.nixlore.dev>
In-Reply-To: <174802@nixpkgs.nixlore.dev>
References: <174802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174802#issuecomment-1778160717
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the bad news is that the latest released ossia-score doesn't support Qt 6.6, so I've pushed a build from master, but we'll need to wait until next release.

ah yes, sorry I'm super late for tagging a release but current master is tested with 6.6 (and that's what next release will build against too, I just hit some deep problems with symbol limits on Win32 which cause me to have to rethink the entire build...)
