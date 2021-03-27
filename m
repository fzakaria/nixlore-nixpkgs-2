From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: 2020.3.304 -> 2021.1.1.52
Date: Sat, 27 Mar 2021 20:38:39 +0000
Message-ID: <117354.r622700299@nixpkgs.nixlore.dev>
In-Reply-To: <117354@nixpkgs.nixlore.dev>
References: <117354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117354#pullrequestreview-622700299
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd prefer if we could resolve the `tbb` duplication, but that seems OK to do in a follow-up.  Not being able to run `patchelf` on the binary RPaths due to licensing restrictions makes this tricky.

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
