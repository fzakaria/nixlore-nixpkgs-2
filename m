From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: make gzipped docker images faster to update by rsync
Date: Fri, 23 Dec 2022 11:18:58 +0000
Message-ID: <207403.c1363865673@nixpkgs.nixlore.dev>
In-Reply-To: <207403@nixpkgs.nixlore.dev>
References: <207403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207403#issuecomment-1363865673
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This enable the --rsyncable flag of pigz to make docker images faster to update via rsync.

cc @flokli I believe this will positively impact casync too.

@ofborg test docker-tools
