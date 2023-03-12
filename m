From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix build by downgrading maxima to 5.45
Date: Sun, 12 Mar 2023 10:27:09 +0000
Message-ID: <220559.r1335999351@nixpkgs.nixlore.dev>
In-Reply-To: <220559@nixpkgs.nixlore.dev>
References: <220559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220559#pullrequestreview-1335999351
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Overriding would be possible too, both options have their advantages and disadvantages. Copying is robust, avoids unnecessary breakage due to a moving target. Overriding reduces duplicate code, forces you to re-evaluate whether the override is still necessary when it breaks.

I think as long as we remember to clean up the copy once it is not necessary anymore its fine to go ahead as-is and merge this. I'll leave the decision to you @collares though.

Reviewed-by: timokau <timokau@users.noreply.github.com>
