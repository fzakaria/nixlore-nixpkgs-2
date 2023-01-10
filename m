From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix nvme scanning
Date: Tue, 10 Jan 2023 13:27:22 +0000
Message-ID: <205165.c1377271562@nixpkgs.nixlore.dev>
In-Reply-To: <205165@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165#issuecomment-1377271562
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we know what causes disk block devices to be created with group set to `disk`?

Why isn't this change to udev rules something we'd want to happen always, regardless of whether anyone's using `smartctl_exporter`? If this change causes undesired effects, we shouldn't make it silently even for those who use smartctl_exporter. If it doesn't, I don't see why it's not useful always.
