From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: clarify array semantics
Date: Wed, 18 Aug 2021 15:56:45 +0000
Message-ID: <130598.c901232218@nixpkgs.nixlore.dev>
In-Reply-To: <130598@nixpkgs.nixlore.dev>
References: <130598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130598#issuecomment-901232218
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed in https://github.com/NixOS/nixpkgs/pull/132490
This removes a line of gathering the result of times into a separate file.
`times` is not a great fit for clarifying the array semantics because it's a command that spans multiple lines.
