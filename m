From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Use Git 2.35.x to avoid bug in 2.36.1
Date: Wed, 22 Jun 2022 06:47:24 +0000
Message-ID: <177776.c1162712779@nixpkgs.nixlore.dev>
In-Reply-To: <177776@nixpkgs.nixlore.dev>
References: <177776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177776#issuecomment-1162712779
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this works if the gitaly patches are not required anyways. I haven't noticed a bug until now anyways, so maybe they aren't.

GitLab docs specifically call out potential patches. Maybe there aren't any at the moment, but presumably there have been some in the past, and may be some in the future. #174393 seems better in that regard.

But then #174393 unnecessarily changes other parts of the code, resulting in a messy diff. ;)
