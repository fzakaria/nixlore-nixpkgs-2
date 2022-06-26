From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrepl: add version to ldflags and strip binary
Date: Sun, 26 Jun 2022 13:58:23 +0000
Message-ID: <179183.c1166541494@nixpkgs.nixlore.dev>
In-Reply-To: <179183@nixpkgs.nixlore.dev>
References: <179183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179183#issuecomment-1166541494
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When searching for it, there are quite some builds doing it. I noticed it initially due an open PR to strip noisetorch.

https://github.com/NixOS/nixpkgs/search?q=%22-w%22+%22-s%22&type=code

 
The search pattern is not the best, but it points to some go programs, which have the flags set.

#178877
