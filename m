From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: 2.2.2 -> 3.0.1
Date: Sun, 14 May 2023 20:11:11 +0000
Message-ID: <231301.c1546991040@nixpkgs.nixlore.dev>
In-Reply-To: <231301@nixpkgs.nixlore.dev>
References: <231301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231301#issuecomment-1546991040
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for appling my suggestions. Still one issue: fetchzip failes because the ZIP has a flat list of files. Option stripRoot=false could help.
