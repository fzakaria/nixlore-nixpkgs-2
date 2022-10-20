From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustc: don't strip bootstrap on darwin
Date: Thu, 20 Oct 2022 01:45:03 +0000
Message-ID: <196815.c1284793172@nixpkgs.nixlore.dev>
In-Reply-To: <196815@nixpkgs.nixlore.dev>
References: <196815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196815#issuecomment-1284793172
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surprising this has been working without `dontStrip`.

Yeah, certainly weird considering how we've had stripping for the rlibs disabled in the regular build since early 2018(!)
