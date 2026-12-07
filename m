From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea doesn't work for user other than `gitea`
Date: Mon, 07 Dec 2026 23:19:38 +0000
Message-ID: <201672.c7499280503@nixpkgs.nixlore.dev>
In-Reply-To: <201672@nixpkgs.nixlore.dev>
References: <201672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201672#issuecomment-7499280503
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working as designed: the module only creates the default gitea user, and a custom services.gitea.user has to be declared by the user, as confirmed in this thread.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
