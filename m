From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slop: fix build
Date: Wed, 15 Feb 2023 12:41:53 +0000
Message-ID: <216371.c1431308606@nixpkgs.nixlore.dev>
In-Reply-To: <216371@nixpkgs.nixlore.dev>
References: <216371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216371#issuecomment-1431308606
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj Do you happen to know what caused this to regress off the top of your head, as it [regressed very recently](https://hydra.nixos.org/job/nixpkgs/trunk/slop.x86_64-linux)? No changes to our GLEW package stick out, and there's been no changes to slop other than this one.

If not, I can bisect, but was just hoping you'd know :)
