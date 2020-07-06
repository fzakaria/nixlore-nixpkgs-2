From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] lynis: 2.7.5 -> 3.0.0
Date: Mon, 06 Jul 2020 21:44:41 +0000
Message-ID: <92051.c654481290@nixpkgs.nixlore.dev>
In-Reply-To: <92051@nixpkgs.nixlore.dev>
References: <92051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92051#issuecomment-654481290
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A major version bump for a stable release is a tough call, since there can be breaking changes.

Can you try and see if the patches can be applíed onto 2.7.5? It should be these two:

- https://github.com/CISOfy/lynis/pull/594.patch
- https://github.com/CISOfy/lynis/commit/3b9eda53cc20e851c4456618f027bc9ea794ad30.patch
