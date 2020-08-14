From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_3: use less resources when building Bazel
Date: Fri, 14 Aug 2020 14:43:15 +0000
Message-ID: <95214.c674108439@nixpkgs.nixlore.dev>
In-Reply-To: <95214@nixpkgs.nixlore.dev>
References: <95214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95214#issuecomment-674108439
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did this go in the generic section and not in the darwin-specific bits? It’s not broken on Linux, but it will increase the build time for both.
