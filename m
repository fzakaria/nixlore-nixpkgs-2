From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: disable kernel compatibility checks
Date: Sun, 14 Nov 2021 08:50:03 +0000
Message-ID: <145485.c968249220@nixpkgs.nixlore.dev>
In-Reply-To: <145485@nixpkgs.nixlore.dev>
References: <145485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145485#issuecomment-968249220
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 This behavior is already behind the flag `boot.zfs.enableUnstable` which I think is sufficient, especially in conjunction with the warning message in the option text and the documented change in the release notes.
