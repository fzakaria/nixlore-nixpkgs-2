From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.debugpy
Date: Fri, 05 May 2023 12:54:22 +0000
Message-ID: <230030.c1536220115@nixpkgs.nixlore.dev>
In-Reply-To: <230030@nixpkgs.nixlore.dev>
References: <230030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230030#issuecomment-1536220115
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yep! It seems like it's flaking on a timeout. It doesn't look like you can disable them, so I submitted a PR to scale the defaults by a factor of 4 on tests: #230112
