From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update linux_latest, add release notes
Date: Sat, 15 May 2021 09:10:05 +0000
Message-ID: <122598.c841627329@nixpkgs.nixlore.dev>
In-Reply-To: <122598@nixpkgs.nixlore.dev>
References: <122598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122598#issuecomment-841627329
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use zfs and newer linux versions extensively and agree with the current approach: I want to use the latest kernel I can, and if that means not using the actual latest kernel in nixpkgs, I want to know that (getting an error is a good way to achieve this) and specify it explicitly using a numbered attr as @Atemu suggests.
