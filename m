From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: remove perl enableThreading=false override from stage1
Date: Sat, 23 Apr 2022 04:02:45 +0000
Message-ID: <169746.c1107354982@nixpkgs.nixlore.dev>
In-Reply-To: <169746@nixpkgs.nixlore.dev>
References: <169746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169746#issuecomment-1107354982
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest push breaks the dependency cycle between this PR and #161925, so they can be evaluated independently.
