From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: convert nixos manpages to commonmark
Date: Thu, 26 Jan 2023 16:56:42 +0000
Message-ID: <161122.c1405308167@nixpkgs.nixlore.dev>
In-Reply-To: <161122@nixpkgs.nixlore.dev>
References: <161122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161122#issuecomment-1405308167
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we've looked into this a bit. we could use markdown to write manpages if we add a few more extensions, but since troff can also render to html (albeit slightly less pretty) it seems that mdoc/troff is the better source format for these files.
