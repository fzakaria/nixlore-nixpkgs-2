From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 4.2.0
Date: Wed, 09 Nov 2022 13:46:45 +0000
Message-ID: <141822.c1308790984@nixpkgs.nixlore.dev>
In-Reply-To: <141822@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822#issuecomment-1308790984
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be clear, I'm talking about bugs unique to Nix because of the read-only store. And we still do not have a solution to the problem outlined in https://github.com/NixOS/nixpkgs/pull/141822#issuecomment-986750754 where there are illegal references to the /nix/store being stored in the database. Which is a choice of the program that we can't override without patching the source code. It seems like a lot of time to spend on this (in my view) bad software.
