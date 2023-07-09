From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add plugin support
Date: Sun, 09 Jul 2023 12:21:08 +0000
Message-ID: <240521.c1627700319@nixpkgs.nixlore.dev>
In-Reply-To: <240521@nixpkgs.nixlore.dev>
References: <240521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240521#issuecomment-1627700319
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbek you can try to `git revert 086b323b403fdd8a670e95fac1b318004b56dc6b` (commit of the pr mentioned above) and check if it builds again, if it does you know that the pr above introduced the problem and if it doesn't we have to look for other changes.
