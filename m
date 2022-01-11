From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: remove qt for x86_64-darwin due to build issues with qt
Date: Tue, 11 Jan 2022 23:18:07 +0000
Message-ID: <153113.c1010453662@nixpkgs.nixlore.dev>
In-Reply-To: <153113@nixpkgs.nixlore.dev>
References: <153113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153113#issuecomment-1010453662
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No no, I'm saying the current directory indeed has precedence and therefore the stdlib tries to include a file containing just a version number.

That might be a good temporary workaround. Does mean the core of these issues will have one less motivating factor to get fixed but I guess that's upstream's responsibility.
