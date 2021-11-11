From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Thu, 11 Nov 2021 19:17:03 +0000
Message-ID: <145507.r804136802@nixpkgs.nixlore.dev>
In-Reply-To: <145507@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#pullrequestreview-804136802
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation looks good. However I think the fact that something like this is required in the first place hints at other problems. I think this PR should be more clear about this, explaining when this function should and should not be used, along with some examples. Ideally we wouldn't need such a function, and people shouldn't use it unless they are sure they need it.
