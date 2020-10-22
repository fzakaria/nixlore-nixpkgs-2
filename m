From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bazel_git and protobuf-java packages
Date: Thu, 22 Oct 2020 11:22:25 +0000
Message-ID: <101292.c714425674@nixpkgs.nixlore.dev>
In-Reply-To: <101292@nixpkgs.nixlore.dev>
References: <101292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101292#issuecomment-714425674
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bazel has a pretty tight release cycle (every 2 months or so), is there a particular reason we want a master version? I don’t see it being updated regularly to be honest, and if you need it for your downstream project it should be possible to just copy these expressions there.
