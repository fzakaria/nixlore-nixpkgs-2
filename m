From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers=false and root.hashedPassword is set, yet nixos-install prompts for password:
Date: Fri, 20 Nov 2020 02:14:23 +0000
Message-ID: <95778.c730800968@nixpkgs.nixlore.dev>
In-Reply-To: <95778@nixpkgs.nixlore.dev>
References: <95778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95778#issuecomment-730800968
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by c1a202de051c197675d3ae67dd0d934329309090 somehow. (https://github.com/NixOS/nixpkgs/pull/16703)
