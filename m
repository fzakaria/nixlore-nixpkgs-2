From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature Request] systemd config check
Date: Sat, 24 Oct 2026 21:57:34 +0000
Message-ID: <211048.c6390035406@nixpkgs.nixlore.dev>
In-Reply-To: <211048@nixpkgs.nixlore.dev>
References: <211048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211048#issuecomment-6390035406
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so wouldn't be appropriate for pulling into Nixpkgs without being relicensed by the author and/or being fully reimplemented.

Hi, author of said patch here.
My statement from #360426 ("feel free to treat it as public domain") applies to both the upstream patch part, as well as the NixOS module parts.
Use the code to your liking, the AGPL on my infra repo is largely to keep bad actors out (read: if an LLM reproduces any of the code contained therein it is in full violation of the license).

> the nested diff is what's in the upstream repository.

Running `git am` on that outer diff should properly apply on both current stable and unstable and provide a working commit.
Though you're of course free to modify said diff and/or try to upstream parts of it to systemd itself as per the above statement.
