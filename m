From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix build by downgrading maxima to 5.45
Date: Sat, 11 Mar 2023 19:59:50 +0000
Message-ID: <220559.c1465000913@nixpkgs.nixlore.dev>
In-Reply-To: <220559@nixpkgs.nixlore.dev>
References: <220559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220559#issuecomment-1465000913
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think emulating the approach taken in the previous PR is fair. I'd be happy to defer to other Sage maintainers (@timokau was the author of the previous PR, in particular) on this. One relevant thing is that the previous PR was pre-#119942, and the feature added there really helps with version overrides.

Either way, many thanks for helping with Sage maintenance! I will merge this tomorrow if the Sage maintainers haven't reached a conclusion until then.
