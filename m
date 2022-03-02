From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Wed, 02 Mar 2022 20:39:07 +0000
Message-ID: <147077.c1057356279@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-1057356279
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's looking really good now. One thing I'm not yet sure about though is the name of this function. Which of these (or others) is best?
- `updateManyAttrPaths` (current name)
- `updateAttrPaths` (many is implicit from the `Paths`)
- `updateByAttrPaths` (but actually it's not updating the attribute paths, but rather the values at these paths, so add `By`)
- `updateAttrsByPaths` (but then we should probably mirror `lib.setAttrByPath` like this)

I feel like the last one is maybe the best
