From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: disable broken interpreters
Date: Tue, 27 Jun 2023 04:01:49 +0000
Message-ID: <239842.c1608758110@nixpkgs.nixlore.dev>
In-Reply-To: <239842@nixpkgs.nixlore.dev>
References: <239842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239842#issuecomment-1608758110
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My version has an updated `preConfigure` that gets the ldflags and cppflags for all of `[ ncurses ] ++ perl.propagatedBuildInputs`, that's probably what's missing for the perl thing. As for ruby, my local version is using `ruby_3_1`, so maybe that's the fix there?
