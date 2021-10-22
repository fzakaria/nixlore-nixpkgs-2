From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various cross improvements
Date: Fri, 22 Oct 2021 05:47:04 +0000
Message-ID: <142415.r786448012@nixpkgs.nixlore.dev>
In-Reply-To: <142415@nixpkgs.nixlore.dev>
References: <142415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142415#pullrequestreview-786448012
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Haven't tested, but diff LGTM.

I can imagine that we want the fix for the cc linker error in librsvg on a higher level, e.g. in the cargoSetupHook? This works for now but might be needed for every new rust package (unless librsvg does something unexpected in their build system).

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
