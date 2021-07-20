From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 20 Jul 2021 02:52:17 +0000
Message-ID: <130380.c883010898@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-883010898
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Start packaging `elementary-tasks` as there will be a 6.0.0 release (https://github.com/elementary/tasks/pull/254).

Not shipped by default yet as I also encountered https://github.com/elementary/tasks/issues/243#issuecomment-846259496 on both my NixOS (with `elementary-tasks` I just packaged) and elementary OS 6 Beta 2 (with `elementary-tasks` shipped in the live media) (haven't test if there are other bugs yet). If you know how to fix this please send a PR to the upstream. :-)

Update: `elementary-tasks` upgraded to 6.0.0
