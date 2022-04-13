From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Disk quota module
Date: Wed, 13 Apr 2022 17:36:37 +0000
Message-ID: <166575.c1098313530@nixpkgs.nixlore.dev>
In-Reply-To: <166575@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575#issuecomment-1098313530
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not experienced with quotas.

The arguments above make sense to me, given that some file systems have more and different quota options than others.

I'm not even sure where to find a good resources that describes how quotas _really work_. Where are the per-user quota limits stored, and where is the bookkeeping done? How/when does the kernel (?) check them, is it it on write syscalls?
