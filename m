From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/os-release: generate from attrset
Date: Tue, 08 Mar 2022 12:55:49 +0000
Message-ID: <162168.c1061748019@nixpkgs.nixlore.dev>
In-Reply-To: <162168@nixpkgs.nixlore.dev>
References: <162168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162168#issuecomment-1061748019
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that should also work. It'll still create it as a symlink, but being symlinked to an actual file would allow the `-f` test to pass. Either way, the `os-release` check may still require fixing. Thanks
