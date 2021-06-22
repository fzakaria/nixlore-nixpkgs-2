From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] makeWrapper: Add a test and support for deduplicated vars
Date: Tue, 22 Jun 2021 11:32:14 +0000
Message-ID: <127678.c865905312@nixpkgs.nixlore.dev>
In-Reply-To: <127678@nixpkgs.nixlore.dev>
References: <127678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127678#issuecomment-865905312
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think my and @symphorien's issues are feasibly solved by globbing. I instead propose looping through the elements like this: https://github.com/talyz/nixpkgs/commit/4c2e757d13df8e304cc9224ac452e96206c6801d. It's not exactly pretty and could probably do with some additional comments, but it solves the issues at hand.
