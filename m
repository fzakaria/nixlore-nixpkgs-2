From: "christian-burger" <christian-burger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: enable pam_mount when cryptHomeLuks is set
Date: Tue, 12 Jul 2022 10:09:16 +0000
Message-ID: <178431.c1181574759@nixpkgs.nixlore.dev>
In-Reply-To: <178431@nixpkgs.nixlore.dev>
References: <178431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178431#issuecomment-1181574759
X-GitHub-Login: christian-burger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NetaliDev Since there is no maintainer for `pam_mount` anymore, you seem to be the most logical choice for a review, judging from the commit history of the file I changed. I hope, you can spare the time to take a look at this minor change. It's actually just two lines of code in `nixos/modules/security/pam_mount.nix`, the rest (most of the code) is rudimentary testing of the change and related boilerplate. Thank you.
