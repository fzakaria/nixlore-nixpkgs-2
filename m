From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-02-15
Date: Sat, 18 Feb 2023 11:12:51 +0000
Message-ID: <216499.c1435645379@nixpkgs.nixlore.dev>
In-Reply-To: <216499@nixpkgs.nixlore.dev>
References: <216499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216499#issuecomment-1435645379
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao @trofi [11b095e](https://github.com/NixOS/nixpkgs/commit/11b095e8805aa123a4d77a5e706bebaf86622879) (master) and [fa0633e](https://github.com/NixOS/nixpkgs/commit/fa0633e7faac4be522850c55854683db71ef6d8f) (staging-next) produce a merge conflict. I could just resolve it, and we keep both changes, but since they both seem to be different solutions for the same issue, maybe we only need to keep one?

Yeah, I suggest dropping/reverting the `master` change in `staging-next`.
