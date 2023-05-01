From: "mped-oticon" <mped-oticon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/proxmox-image: fix SIGABRT during image generation
Date: Mon, 01 May 2023 15:51:33 +0000
Message-ID: <224282.c1529857609@nixpkgs.nixlore.dev>
In-Reply-To: <224282@nixpkgs.nixlore.dev>
References: <224282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224282#issuecomment-1529857609
X-GitHub-Login: mped-oticon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hernad Thanks for the diskSize! I'd like to see that go in :+1: .
But I do think writing to $out does not solve the SIGABRT in the general case.
