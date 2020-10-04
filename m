From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup: Generated start script is broken
Date: Sun, 04 Oct 2020 19:50:00 +0000
Message-ID: <99588.c703306663@nixpkgs.nixlore.dev>
In-Reply-To: <99588@nixpkgs.nixlore.dev>
References: <99588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99588#issuecomment-703306663
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well calling the script manually doesn't work since it depends on the environment defined in the systemd service. So can you please show us what's in the `journald`-logs when starting the script (`journalctl -u borgbackup-job-home.service`) and what your systemd unit looks like (`systemctl cat borgbackup-job-home.service`)?
