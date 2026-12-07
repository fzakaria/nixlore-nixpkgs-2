From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patching docker dependency of aws-sam-cli 1.52.0 forces docker to be present
Date: Mon, 07 Dec 2026 23:21:39 +0000
Message-ID: <179708.c7499323029@nixpkgs.nixlore.dev>
In-Reply-To: <179708@nixpkgs.nixlore.dev>
References: <179708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179708#issuecomment-7499323029
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested aws-sam-cli 1.172.1 from current master without any Docker socket: `sam validate` and `sam package` on a template run without a Docker connection error.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
