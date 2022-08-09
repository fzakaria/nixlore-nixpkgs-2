From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scanning with utsushi results in SIGPIPE after upgrade to 22.05
Date: Tue, 09 Aug 2022 19:43:37 +0000
Message-ID: <177572.c1209801936@nixpkgs.nixlore.dev>
In-Reply-To: <177572@nixpkgs.nixlore.dev>
References: <177572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177572#issuecomment-1209801936
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should offer both utsushi and imagescan as packages, than the user can choose.

This could be a solution.

I am not sure yet, whether the problem may also stem from one of the patches introduced or the `sed` command removed in that commit.

As I am getting a `SIGPIPE` error, I think it possible that the problem may be related to the imagick (or a similar) dependency.
