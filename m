From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: use fetchFromGitHub, fix shellcheck hints
Date: Fri, 15 Sep 2023 20:18:57 +0000
Message-ID: <238836.c1721815819@nixpkgs.nixlore.dev>
In-Reply-To: <238836@nixpkgs.nixlore.dev>
References: <238836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238836#issuecomment-1721815819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if we should support this usecase as it would make the update script a bit more complex and with every change we would need to think about how it would impact you. How about you just copy the script and adopt it to your needs? Then we can't break it unexpectedly. 😬
