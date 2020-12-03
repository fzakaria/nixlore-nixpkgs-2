From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: add syntax to /etc/fstab header
Date: Thu, 03 Dec 2020 17:34:13 +0000
Message-ID: <105786.c738166091@nixpkgs.nixlore.dev>
In-Reply-To: <105786@nixpkgs.nixlore.dev>
References: <105786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105786#issuecomment-738166091
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it doesn't have to be edited (though when something goes wrong, like you have two disks with the same UUID, it can be good to bypass nix), but just to inspect the system. I dunno about systemd mount units but if we do that, we should put some doc in the fstab. 
I wonder if this PR could break some tests.
