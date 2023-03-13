From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gamescope: 3.11.49 -> 3.11.52-beta6
Date: Mon, 13 Mar 2023 21:22:31 +0000
Message-ID: <219548.c1466981701@nixpkgs.nixlore.dev>
In-Reply-To: <219548@nixpkgs.nixlore.dev>
References: <219548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219548#issuecomment-1466981701
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `fetchpatch` actually breaks patches (from GitHub) that rename files. The OpenVR patch to support the system installation of jsoncpp, also included headers of the in-tree jsoncpp, which is why there was this mismatch.
> 
> Am I missing a specific option of `fetchpatch` here?

Try to reference the commit not the PR. We don't reference the PR, only commits. Because PR can change.
