From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psautohint: Disable flaky test_hashmap_old_version test
Date: Fri, 24 Mar 2023 13:56:19 +0000
Message-ID: <222731.c1482843809@nixpkgs.nixlore.dev>
In-Reply-To: <222731@nixpkgs.nixlore.dev>
References: <222731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222731#issuecomment-1482843809
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While psautohint itself doesn't seem to depend on pytest-randomly, I just remembered that nixbuild.net (a service I use for buildiing packages remotely) has an option to randomise fs directory listing, which may also be causing the issue when run there, depending on what tests get run first.
