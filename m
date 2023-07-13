From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.70.0 -> 1.71.0
Date: Thu, 13 Jul 2023 21:10:10 +0000
Message-ID: <243283.c1634924555@nixpkgs.nixlore.dev>
In-Reply-To: <243283@nixpkgs.nixlore.dev>
References: <243283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243283#issuecomment-1634924555
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after some further inspection, it looks like it tried to build cargo and rust-analyzer which pulled in the extra dependencies, I will try to remove them instead of adding the dependencies
