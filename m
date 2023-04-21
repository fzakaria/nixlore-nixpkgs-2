From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs*: normalise names to better fit other packages
Date: Fri, 21 Apr 2023 13:07:59 +0000
Message-ID: <199835.c1517812446@nixpkgs.nixlore.dev>
In-Reply-To: <199835@nixpkgs.nixlore.dev>
References: <199835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199835#issuecomment-1517812446
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't need an RFC and I think this is a good change. However, it's really hard to see what actually changed due to the size of this PR and there being no separation into commits. I think it should be a first commit for the renames from `nodejs_<n>_x` to `nodejs_<n>`, and then another that does the treewide change
