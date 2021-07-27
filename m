From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpodder: Crash and coredump when trying to import OPML file
Date: Tue, 27 Jul 2021 21:32:26 +0000
Message-ID: <131558.c887849085@nixpkgs.nixlore.dev>
In-Reply-To: <131558@nixpkgs.nixlore.dev>
References: <131558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131558#issuecomment-887849085
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strictDeps = false;` indeed fixes this issue, see PR #131738
