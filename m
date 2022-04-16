From: "ifd3f" <ifd3f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Sat, 16 Apr 2022 18:24:52 +0000
Message-ID: <166858.c1100725973@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1100725973
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kellianoy what storage backend are you using? Seems to work fine on ZFS for me. Also, when did you last pull from my fork?

EDIT: Never mind, seems to be btrfs. I'll look into it. In the meantime, if you don't have any data that's too sensitive on that machine, maybe see if deleting and recreating the storage pool works?
