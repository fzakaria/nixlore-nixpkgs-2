From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wasabi: 0.7.1 -> 0.8.0
Date: Thu, 27 Aug 2020 13:36:43 +0000
Message-ID: <96464.c681953595@nixpkgs.nixlore.dev>
In-Reply-To: <96464@nixpkgs.nixlore.dev>
References: <96464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96464#issuecomment-681953595
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * [x]  Diff mostly LGTM. Suggestions would be to add a changelog and switch to `pytestCheckHook`, but not required.

Version bumps are always a good excuse to add other improvements, so switched to `pytestCheckHook` and added `meta.changelog`. The commit message now also has a pointer to the changelog item.

Thanks for the comments!
