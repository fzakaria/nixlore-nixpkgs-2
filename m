From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: deunify clang/gcc treatment of -isystem
Date: Sat, 08 Apr 2023 08:00:52 +0000
Message-ID: <225220.c1500819871@nixpkgs.nixlore.dev>
In-Reply-To: <225220@nixpkgs.nixlore.dev>
References: <225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225220#issuecomment-1500819871
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I'll go for a workaround using this just for the specific breakage(s) in the current staging-next, as rebuilding linux stdenvs is quite costly.

I'll submit that as a separate PR.

It may not fix all the breakage, but it will fix `scipy`.
