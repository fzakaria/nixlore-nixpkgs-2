From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ImageExifTool: 12.16 -> 12.29
Date: Sun, 11 Jul 2021 15:42:29 +0000
Message-ID: <129936.c877822661@nixpkgs.nixlore.dev>
In-Reply-To: <129936@nixpkgs.nixlore.dev>
References: <129936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129936#issuecomment-877822661
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @r-rmcgibbo I backported an upstream patch for `pythonPackages.mat2`, addressing a whitespace difference in the testes due to the new ExifTool version.

As this is just a small change, directly depending on this Pull Request's initial commit, I just added it here instead of creating a second Pull Request. I would love to have a feedback from `mat2`'s maintainer, @dotlambda.
