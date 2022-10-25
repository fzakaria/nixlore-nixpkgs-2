From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_17: remove
Date: Tue, 25 Oct 2022 14:44:58 +0000
Message-ID: <185756.c1290670984@nixpkgs.nixlore.dev>
In-Reply-To: <185756@nixpkgs.nixlore.dev>
References: <185756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185756#issuecomment-1290670984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't disagree but regardless of whatever comments we add to the file when it's marked as broken if the package still builds with the cached FOD we can't stop people from removing the broken setting.

Also remove vendorSha to prevent this? or we add a comment that simply removing meta = broken is not allowed and then we must insist on it.
