From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Thu, 02 Mar 2023 10:32:20 +0000
Message-ID: <217585.c1451646597@nixpkgs.nixlore.dev>
In-Reply-To: <217585@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#issuecomment-1451646597
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you have a look? Probably needs to drop our `-Werror=stringop-overflow` hack. Or make it conditional on `gcc`.

Yes, before i only edited it in the gcc cmake file.
