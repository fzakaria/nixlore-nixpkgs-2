From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: prefer self over super and, add dependencies for completion-*, gitsigns-nvim, and telescope-* plugins
Date: Tue, 20 Apr 2021 22:49:09 +0000
Message-ID: <119977.c823647226@nixpkgs.nixlore.dev>
In-Reply-To: <119977@nixpkgs.nixlore.dev>
References: <119977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119977#issuecomment-823647226
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @SuperSandro2000, thanks so much as always for the quick review.

Did you ever happen to get a chance to read my comment here?: https://github.com/NixOS/nixpkgs/pull/119356#issuecomment-819019006

I suspect I'm just missing something, but if I'm not, wouldn't it be better policy to default to using `self` when specifying these dependencies rather than `super`?
