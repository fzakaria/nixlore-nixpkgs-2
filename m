From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.stringLike: init
Date: Fri, 22 Sep 2023 11:30:41 +0000
Message-ID: <256353.c1731264377@nixpkgs.nixlore.dev>
In-Reply-To: <256353@nixpkgs.nixlore.dev>
References: <256353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256353#issuecomment-1731264377
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that the motivating issue was better solved with `str`, so it seems that this PR is not urgent (and generally it's ok for types to be defined locally until properly reviewed etc).

Plan sgtm @infinisil. I'll add that the `is*` functions should also be considered in the design and/or explanation and/or improvements, as this type and name are meant to align with `isStringLike`.

As for the design part (ie making changes) we might want to gather requirements in the form of simple use cases first so we can more easily test designs we come up with.
