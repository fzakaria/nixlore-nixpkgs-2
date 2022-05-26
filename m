From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: split documentation into separate outputs
Date: Thu, 26 May 2022 16:16:21 +0000
Message-ID: <173325.c1138746972@nixpkgs.nixlore.dev>
In-Reply-To: <173325@nixpkgs.nixlore.dev>
References: <173325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173325#issuecomment-1138746972
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Thanks for pointing this out. I totally missed those checks. Do you know why they are in status `neutral`. If a command exits with error code 1 I would consider this an error.
