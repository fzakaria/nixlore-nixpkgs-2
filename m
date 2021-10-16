From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [21.05] Kernel backports
Date: Sat, 16 Oct 2021 18:38:54 +0000
Message-ID: <141855.c944979125@nixpkgs.nixlore.dev>
In-Reply-To: <141855@nixpkgs.nixlore.dev>
References: <141855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141855#issuecomment-944979125
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only problem we have here is linux_latest-libre which is still broken (I fixed linux-libre previously). I'll look into it and backport that fix separately, this shouldn't hurt anyone since linux_latest-libre is currently marked as broken (for a while).
