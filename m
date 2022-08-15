From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-team: fix build on aarch64-darwin
Date: Mon, 15 Aug 2022 11:58:35 +0000
Message-ID: <186701.c1214931786@nixpkgs.nixlore.dev>
In-Reply-To: <186701@nixpkgs.nixlore.dev>
References: <186701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186701#issuecomment-1214931786
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if there's no way to pin the used go version? (it would build with go_1_17)
 
go 1.17 is EOL and we'll be removing it as soon as is practical so this will need to be patched anyway or it will end up being marked as broken.
