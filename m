From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow passing a template config file to gitlab-runner register
Date: Mon, 07 Dec 2026 19:13:36 +0000
Message-ID: <103210.c7493288371@nixpkgs.nixlore.dev>
In-Reply-To: <103210@nixpkgs.nixlore.dev>
References: <103210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103210#issuecomment-7493288371
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the module maintainer pointed out, everything `gitlab-runner register` accepts can be set through `registrationConfigFile` and `registrationFlags`, and the reporter confirmed this was enough. The module documentation now includes an example (0d876f62c416).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
