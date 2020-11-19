From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug in latest Intel microcode update results in failure to boot and heavy screen glitching on Dell XPS 13 9310
Date: Thu, 19 Nov 2020 19:25:16 +0000
Message-ID: <104301.c730586598@nixpkgs.nixlore.dev>
In-Reply-To: <104301@nixpkgs.nixlore.dev>
References: <104301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104301#issuecomment-730586598
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than revert, I'll submit a PR that updates the package to point to the aforementioned Intel commit that supposedly removes the culprit microcode.
