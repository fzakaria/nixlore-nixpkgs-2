From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 08:59:05 +0000
Message-ID: <125885.c855364609@nixpkgs.nixlore.dev>
In-Reply-To: <125885@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885#issuecomment-855364609
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlesl added the commit that references stripping. Let me know if you think it's a little too much to add a comment and leave the default.

Unless I'm wrong, even after being stripped, the reference to erlang remains. So I still need to do some grep magic to remove it in the postFix hook of mix-release. Since I think you only know at that time if ERTS is present or not. So probably not possible to do it in a buildMix hook.
