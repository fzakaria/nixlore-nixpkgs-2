From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: set reasonable default features
Date: Mon, 26 Dec 2022 17:33:36 +0000
Message-ID: <207831.c1365299782@nixpkgs.nixlore.dev>
In-Reply-To: <207831@nixpkgs.nixlore.dev>
References: <207831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207831#issuecomment-1365299782
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this change is a no-op for `gitMinimal` which is used as `git` in `fetchgit`. Probably some other packages are picking a fully featured git for no good reason? I'll dive deeper but this shouldn't block this PR.
