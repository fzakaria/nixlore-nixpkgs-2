From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: 1.9.14 -> 1.10.5; refactor
Date: Sun, 26 Feb 2023 11:39:10 +0000
Message-ID: <202372.c1445338537@nixpkgs.nixlore.dev>
In-Reply-To: <202372@nixpkgs.nixlore.dev>
References: <202372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202372#issuecomment-1445338537
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for reference: i tried building with a newer revision, and i experienced the same issue as charles described with needing java 15. i tried to use the adoptopenjdk-jre-hotspot-bin-15, but then there was another issue with missing dependency or similar. so i suppose what remains is trying to overrideAttrs for the standard jdk 15.
