From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sun, 06 Mar 2022 12:20:33 +0000
Message-ID: <162624.c1059952771@nixpkgs.nixlore.dev>
In-Reply-To: <162624@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#issuecomment-1059952771
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The migration should probably be its own systemd unit `netbox-migration.service`

Just the migration or also the other preStart-Commands (e.g. collectstatic)?
