From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Thu, 18 Jul 2024 18:32:39 +0000
Message-ID: <255783.c2237242606@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2237242606
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought that this comment [#255783 (comment)](https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2114508450) suggested the kill-all script instead of the graceful shutdown.

Thanks for clarifying.
In this case, seems the upstream patch should be applied. And then, the kill all script isn't necessary. Does it make sense?
