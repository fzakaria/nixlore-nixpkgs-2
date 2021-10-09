From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_hardened: make hardened patchset less picky
Date: Sat, 09 Oct 2021 12:57:07 +0000
Message-ID: <139038.c939293031@nixpkgs.nixlore.dev>
In-Reply-To: <139038@nixpkgs.nixlore.dev>
References: <139038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139038#issuecomment-939293031
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See also: #140281. Also, I don't think this change and that change are mutually exclusive.

I just opened https://github.com/NixOS/nixpkgs/pull/141100 where the update script takes care of it. I'm not sure if we really want to "blindly" apply patches for kernel versions where these aren't tested.
