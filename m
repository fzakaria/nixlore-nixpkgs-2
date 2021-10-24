From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.21.1 -> 0.23.1
Date: Sun, 24 Oct 2021 02:25:00 +0000
Message-ID: <142297.c950248795@nixpkgs.nixlore.dev>
In-Reply-To: <142297@nixpkgs.nixlore.dev>
References: <142297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142297#issuecomment-950248795
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting!
I've only got a darwin machine, I should have tested on linux.
Checking for the build file, it is a matter of downloading the mini-dashboard before hand and including it in the build.
https://github.com/meilisearch/MeiliSearch/blob/main/meilisearch-http/build.rs#L43
I've added this to my to-do list.
