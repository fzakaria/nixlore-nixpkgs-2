From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] traefik: add patch for CVE-2022-41717
Date: Sun, 11 Dec 2022 19:07:12 +0000
Message-ID: <205560.c1345632227@nixpkgs.nixlore.dev>
In-Reply-To: <205560@nixpkgs.nixlore.dev>
References: <205560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205560#issuecomment-1345632227
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.6.3 -> 2.9.6 covers really quite a lot of ground, even if upstream doesn't declare any of it to be specifically "breaking". I think it would be better not to drop any surprises on stable users in the last two weeks of this package's support.

NixOS test already broken on 22.05.
