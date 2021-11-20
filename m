From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmTools: set msize to 128KiB
Date: Sat, 20 Nov 2021 19:09:21 +0000
Message-ID: <146783.c974697523@nixpkgs.nixlore.dev>
In-Reply-To: <146783@nixpkgs.nixlore.dev>
References: <146783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146783#issuecomment-974697523
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hibernate test fails with `virtualisation.memorySize = 1024;`
but with 
`virtualisation.memorySize = 2048;`
it takes



`2:26,41`(`135s`)  with`default9PMsizeBytes = 8 * 1024;`

`2:08,42`(`124s`) with `default9PMsizeBytes = 128 * 1024;`
