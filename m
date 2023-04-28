From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Fri, 28 Apr 2023 19:02:45 +0000
Message-ID: <226088.c1527973557@nixpkgs.nixlore.dev>
In-Reply-To: <226088@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#issuecomment-1527973557
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, after spending an hour looking at the code, this would be my plan to move forward:

rename the extraOptions to settings. move the devices & folders to settings and make them into freeformTypes (like extraOptions is now). Then we don't need to serialize all the possibe options for device, folder and global separately and only document the most important ones.
