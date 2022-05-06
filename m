From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add inPureEvalMode
Date: Fri, 06 May 2022 14:39:59 +0000
Message-ID: <157480.r964755664@nixpkgs.nixlore.dev>
In-Reply-To: <157480@nixpkgs.nixlore.dev>
References: <157480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157480#pullrequestreview-964755664
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implementation looks good as a starting point.

However, I think this information should be exposed by Nix directly, rather than having to be detected based on a non-obvious property of `builtins`.
