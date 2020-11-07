From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datefudge: work correctly even if GNU date is not in PATH
Date: Sat, 07 Nov 2020 18:03:45 +0000
Message-ID: <94045.c723475947@nixpkgs.nixlore.dev>
In-Reply-To: <94045@nixpkgs.nixlore.dev>
References: <94045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94045#issuecomment-723475947
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not go for a patchless approach and use `wrapProgram`?
