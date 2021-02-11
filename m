From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Thu, 11 Feb 2021 14:22:29 +0000
Message-ID: <112647.c777495088@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-777495088
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on generation activation does not look like a good idea because then affecting a new user imperatively can make *previous* generation unbootable.
