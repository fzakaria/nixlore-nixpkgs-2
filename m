From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add /var/lib/nixos to pathsNeededForBoot
Date: Sat, 13 Feb 2021 22:40:15 +0000
Message-ID: <112823.c778688298@nixpkgs.nixlore.dev>
In-Reply-To: <112823@nixpkgs.nixlore.dev>
References: <112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112823#issuecomment-778688298
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I ran into it when migrating an existing system to have an ephemeral root filesystem. Wondering why I was logged into a different user's home directory yet still had the ability to use sudo was a little alarming, before I realised what had happened. If you're setting up a fresh system, you would never run into this problem, so I totally understand. (:
