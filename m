From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmTools: set msize to 128KiB
Date: Sat, 20 Nov 2021 19:37:26 +0000
Message-ID: <146783.c974701220@nixpkgs.nixlore.dev>
In-Reply-To: <146783@nixpkgs.nixlore.dev>
References: <146783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146783#issuecomment-974701220
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, 1024M seems like a more reasonable size today. A quick search for some different sizes revealed 37 instances of `memorySize` being changed to 1024.
