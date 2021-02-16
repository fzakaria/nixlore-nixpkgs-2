From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.{aspnetcore,net,sdk}_5_0: 5.0 -> 5.0.102
Date: Tue, 16 Feb 2021 16:17:42 +0000
Message-ID: <112582.c779945158@nixpkgs.nixlore.dev>
In-Reply-To: <112582@nixpkgs.nixlore.dev>
References: <112582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112582#issuecomment-779945158
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding new targets we should fix the packages that break due to the update:
See https://github.com/NixOS/nixpkgs/pull/97803 where this was done for `ryujinx` & `osu-lazer` as part of a previous update.
