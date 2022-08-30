From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Semgrep - additional platform support
Date: Tue, 30 Aug 2022 12:18:12 +0000
Message-ID: <188944.c1231587560@nixpkgs.nixlore.dev>
In-Reply-To: <188944@nixpkgs.nixlore.dev>
References: <188944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188944#issuecomment-1231587560
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3mp3r if upstream packages it in its releases, sure.

`semgrep` is a chore to build from source due to their large amount of vendoring and using custom, non-tagged-released versions of their dependencies. For now we simply make use of their static binary releases.
