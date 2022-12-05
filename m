From: "mmarx" <mmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since systemd-251.3 mdadm doesn't start at boot time
Date: Mon, 05 Dec 2022 00:34:07 +0000
Message-ID: <196800.c1336572761@nixpkgs.nixlore.dev>
In-Reply-To: <196800@nixpkgs.nixlore.dev>
References: <196800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196800#issuecomment-1336572761
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be the same issue as #199551. As a workaround, you can refer to the device using the `/dev/disk/by-id/md-name-…` links.
