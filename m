From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: /etc/shadow owned by root:shadow
Date: Thu, 24 Sep 2020 19:56:01 +0000
Message-ID: <98676.c698556442@nixpkgs.nixlore.dev>
In-Reply-To: <98676@nixpkgs.nixlore.dev>
References: <98676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98676#issuecomment-698556442
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried using Perl's `chown` with `getpwnam`/`getgrnam`, but `getpwnam "root"` and `getgrnam "shadow"` didn't work... So, I had to use `system` and call out to the `chown` binary.

@volth or @stigtsp any interest in taking a look at this?
