From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve jupyter service
Date: Thu, 09 Jul 2020 13:01:24 +0000
Message-ID: <91895.c656113217@nixpkgs.nixlore.dev>
In-Reply-To: <91895@nixpkgs.nixlore.dev>
References: <91895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91895#issuecomment-656113217
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed accidentally using `types.string` instead of `types.str`, and me plus another person have been using this without problems for a week now. The default behavior is also exactly the same as before, so I think this can be safely merged.
