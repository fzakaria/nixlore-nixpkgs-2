From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump VSCode version
Date: Fri, 16 Oct 2020 04:42:12 +0000
Message-ID: <98088.c709764055@nixpkgs.nixlore.dev>
In-Reply-To: <98088@nixpkgs.nixlore.dev>
References: <98088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98088#issuecomment-709764055
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eadwu @Synthetica are vscode/vscodium versions bumped automatically when the script works fine?

Yup! You can see the trace of all previous runs of the bot here: https://github.com/samuela/nixpkgs-upkeep/actions. It creates PRs whenever the update scripts work. I've found that they only ever really break when vscode has a new release but the vscodium version is not yet released.
