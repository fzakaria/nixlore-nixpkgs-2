From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Tue, 25 Aug 2020 00:44:39 +0000
Message-ID: <93777.c679437227@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#issuecomment-679437227
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dali99 I pinged @Infinisil so not your fault. Feel free to open draft PRs whenever you want, it won't bother anyone.

You specified `StateDirectory` so the directory should be created once the service starts. As far as secrets management with `DynamicUser` goes there is a [new feature](https://github.com/systemd/systemd/pull/16568) being added to `systemd` to fix the existing shortcomings.
