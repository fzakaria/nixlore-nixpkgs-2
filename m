From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] packages.json: more subsets
Date: Sat, 21 Aug 2021 10:03:40 +0000
Message-ID: <102509.c903093382@nixpkgs.nixlore.dev>
In-Reply-To: <102509@nixpkgs.nixlore.dev>
References: <102509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102509#issuecomment-903093382
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not that this is a bad solution, the problem is that this is an unsustainable solution.

We need to enforce a single place where subsets *must* be declared and perhaps even apply `recurseIntoAttrs` to all of them.
