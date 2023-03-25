From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsm-client: 8.1.17.0 -> 8.1.17.2 (security update)
Date: Sat, 25 Mar 2023 11:01:22 +0000
Message-ID: <222073.c1483794965@nixpkgs.nixlore.dev>
In-Reply-To: <222073@nixpkgs.nixlore.dev>
References: <222073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222073#issuecomment-1483794965
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging!

> 22.11 is using 8.1.15.2 so we might be forced to mark it with `knownVulnerabitities`.

The backport just failed as it "missed" an older version update.  I created a PR for both updates by hand: #223052 .
