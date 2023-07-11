From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Tue, 11 Jul 2023 01:22:23 +0000
Message-ID: <242397.c1629952351@nixpkgs.nixlore.dev>
In-Reply-To: <242397@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#issuecomment-1629952351
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seriously speaking, these hooks are very independent and self-contained, obviating the `buildZigPackage` framework.

On the other hand, it is too dependent on Bash.
Not a problem, given that Bash is the plumbing of Nixpkgs.
