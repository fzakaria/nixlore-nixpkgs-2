From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: allow splitting entries to xbootldr part
Date: Tue, 19 Sep 2023 02:39:02 +0000
Message-ID: <226692.c1724748158@nixpkgs.nixlore.dev>
In-Reply-To: <226692@nixpkgs.nixlore.dev>
References: <226692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226692#issuecomment-1724748158
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'd prefer to have naming closer to the spec stuff; like `efiSysMountPoint` isn't *quite* what ESP stands for, but at least its close. So `entriesMountPoint` should probably be something more like `xbootMountPoint`.
