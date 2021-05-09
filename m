From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sun, 09 May 2021 00:16:01 +0000
Message-ID: <122201.r655029896@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#pullrequestreview-655029896
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~Don't merge yet, while aszlig is doing some final touches.~



#### General remarks

- We improved over a dozen of test scripts
- Most tests already passed linting, so this linter can hardly be a burden

#### Testing

With our manual testing, we should have covered all test scripts. Some test scripts were not testable because of failed dependencies or evaluation errors. This is ok, because the goal is to prevent _new_ bitrot and avoid surprises and small chores where possible.

#### Conclusion

This PR achieves the goal of https://github.com/NixOS/nixpkgs/issues/72964 with minimal disruption.

Reviewed-by: roberth <roberth@users.noreply.github.com>
