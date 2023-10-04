From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: paperless-scheduler.service fails to start: Failed to set up mount namespacing
Date: Wed, 04 Oct 2023 11:08:35 +0000
Message-ID: <258823.c1746652434@nixpkgs.nixlore.dev>
In-Reply-To: <258823@nixpkgs.nixlore.dev>
References: <258823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258823#issuecomment-1746652434
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably caused by the latest systemd update and something in the mount-sandboxing does not work as expected anymore.
