From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: condition mount-pstore.service on unmounted /sys/fs/pstore
Date: Tue, 25 May 2021 21:02:19 +0000
Message-ID: <123902.c848261754@nixpkgs.nixlore.dev>
In-Reply-To: <123902@nixpkgs.nixlore.dev>
References: <123902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123902#issuecomment-848261754
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `modprobe@pstore.service` requirement should be guarding against a missing pstore module causing that particular failure. Is there any other info you can provide? I'll look into if there are any circumstances under which the pstore module will NOT create that path.
