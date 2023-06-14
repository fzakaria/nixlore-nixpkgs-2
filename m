From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: revert "split debuginfod into its own output"
Date: Wed, 14 Jun 2023 08:38:51 +0000
Message-ID: <237595.c1590741673@nixpkgs.nixlore.dev>
In-Reply-To: <237595@nixpkgs.nixlore.dev>
References: <237595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237595#issuecomment-1590741673
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further digging yesterday led me to the conclusion that debuginfod should probably be its own package, not an output of elfutils. Let's get this fix in so we don't have to wait for the "proper" implementation for the packages to build again.
