From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simpler ZFS/ZED enableMail setup
Date: Tue, 19 Apr 2022 19:22:36 +0000
Message-ID: <132464.c1103005147@nixpkgs.nixlore.dev>
In-Reply-To: <132464@nixpkgs.nixlore.dev>
References: <132464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132464#issuecomment-1103005147
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the wiki page (https://nixos.wiki/wiki/ZFS) in the section for ZED email alerts to include an example override. While I too would like the `enableMail` to be automatic, the current situation isn't bad with the improved documentation. I'd vote to close this issue.

The ZFS package was changed to not include mail support by default to limit it's size: https://github.com/NixOS/nixpkgs/pull/109345
