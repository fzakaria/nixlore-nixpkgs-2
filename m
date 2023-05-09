From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add support for EPBF process monitor
Date: Tue, 09 May 2023 13:34:13 +0000
Message-ID: <229627.c1540136803@nixpkgs.nixlore.dev>
In-Reply-To: <229627@nixpkgs.nixlore.dev>
References: <229627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229627#issuecomment-1540136803
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny thanks for updating the PR to include the minimum kernel version. I added a few review comments to address some of @SuperSandro2000 ‘s concerns, and a few of my own. I think it’s pretty close, just needs some cleanup and a tweak so that it builds both for all kernel types, the current pr has an issue building both zen and non zen due to folder unpack name
