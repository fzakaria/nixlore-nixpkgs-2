From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `substituteAll` is a terrible function and we need to stop using it / fix it
Date: Wed, 14 Jun 2023 21:03:49 +0000
Message-ID: <237216.c1591982770@nixpkgs.nixlore.dev>
In-Reply-To: <237216@nixpkgs.nixlore.dev>
References: <237216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237216#issuecomment-1591982770
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe something could be achieved with structuredAttrs, so that the variables aren't taken from the environment, but from a separate, safe, json file.

Much simpler than structured attrs is probably just prefixing the env vars or dumping the argument to `substituteAll` into a file via `builtins.toJSON` and `passAsFile`.
