From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.14.5 -> 1.14.6
Date: Fri, 06 Aug 2021 10:06:13 +0000
Message-ID: <132878.c894154038@nixpkgs.nixlore.dev>
In-Reply-To: <132878@nixpkgs.nixlore.dev>
References: <132878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132878#issuecomment-894154038
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that this is related to the test itself. For instance `server # [   14.930912] gitea-pre-start[1022]: 2021/08/06 02:44:18 main.go:117:main() [F] Failed to run app with [/nix/store/yz0fwgs79pjmlb1byybkmswpvsy02bic-gitea-1.14.5/bin/gitea admin regenerate hooks]: Error 1146: Table 'gitea.repository' doesn't exist` means that the command from the service itself breaks on a fresh VM.

Feel free to submit a proper fix, but I'd prefer a revert for now to unbreak gitea :)
