From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sticky: 1.12 -> 21
Date: Sat, 10 Sep 2022 11:11:20 +0000
Message-ID: <190642.c1242706522@nixpkgs.nixlore.dev>
In-Reply-To: <190642@nixpkgs.nixlore.dev>
References: <190642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190642#issuecomment-1242706522
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding a update script (instead of using the default one provided by `buildPythonApplication`), a `gitUpdater` with `ignoredVersions` properly set should be fine.
