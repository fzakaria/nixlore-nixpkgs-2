From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Mon, 04 Oct 2021 05:23:25 +0000
Message-ID: <140364.c933153667@nixpkgs.nixlore.dev>
In-Reply-To: <140364@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#issuecomment-933153667
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
Addressed the review comments.

Temurin don't have version 15 while `openjdk16` requires it for bootstrapping.  So, I'm keeping AdoptOpenJDK until `openjdk16` is removed.
