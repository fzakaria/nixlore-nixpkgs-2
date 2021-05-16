From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Sun, 16 May 2021 23:52:16 +0000
Message-ID: <122287.c841897697@nixpkgs.nixlore.dev>
In-Reply-To: <122287@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#issuecomment-841897697
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed commits for bumping the version to the 3.4.0 release. Also we use now Ruby 3.0 and NodeJS 14.

@Izorkin Regarding the automatic cache clearing: I'd love to have it but I don't understand the large PostgreSQL query in the if condition enough yet. I'd like to make sure that cache clearing only happens during upgrades.

I will try to test and finalize this PR during the following week.
