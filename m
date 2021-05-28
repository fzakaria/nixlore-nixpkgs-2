From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesystems: mount-pstore.service improvements
Date: Fri, 28 May 2021 16:14:24 +0000
Message-ID: <124431.c850525777@nixpkgs.nixlore.dev>
In-Reply-To: <124431@nixpkgs.nixlore.dev>
References: <124431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124431#issuecomment-850525777
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'll get on this today. I want to rewrite the service because I noticed systemd-pstore can get started too early with `CONFIG_PSTORE=y`.
