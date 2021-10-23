From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram: move the wrapped binary to `$out/libexec` instead of leaving it in place (usually `$out/bin`)
Date: Sat, 23 Oct 2021 23:12:38 +0000
Message-ID: <142674.c950230418@nixpkgs.nixlore.dev>
In-Reply-To: <142674@nixpkgs.nixlore.dev>
References: <142674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142674#issuecomment-950230418
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this also allow the name to not be changed? The `.script-wrapped` name e.g. shows up in top needs to be passed to e.g. `killall` which is unintuitive. I also had a situation a while ago where a program read its own binary name and could not find resources because it had changed.
