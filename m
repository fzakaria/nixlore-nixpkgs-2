From: "fxcoudert" <fxcoudert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-05-04
Date: Wed, 04 May 2022 16:36:35 +0000
Message-ID: <171497.c1117566577@nixpkgs.nixlore.dev>
In-Reply-To: <171497@nixpkgs.nixlore.dev>
References: <171497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171497#issuecomment-1117566577
X-GitHub-Login: fxcoudert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Homebrew puts 11.2 as 11.3

The release of gcc 12.1.0 will happen on Friday, so I deemed the effort of rebasing a 11.3 port for two weeks not worth it. You can have a look at this branch by the darwin GCC maintainer, if you want: https://github.com/iains/gcc-11-branch/tree/gcc-11-3-apple-si

It contains the diff you can apply on top of 11.3
