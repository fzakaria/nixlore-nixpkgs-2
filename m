From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Thu, 18 Feb 2021 18:26:16 +0000
Message-ID: <112891.c781546478@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-781546478
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too bad that this is already pushed forward -- I was hoping that we could still somehow retain the ability to manage persistent mutable systemd units (the directory in which these files are stored is not so important, it could also very well be `/usr/lib/systemd` or another folder)

Of course, I can provide a patched systemd version and override the systemd package so that this functionality is restored. Still, I don't see this really as a step forward.

Anyway, since the majority believes it is not something we should keep, then I'll have to investigate how I can best support my use cases, without relying on the general availability of this feature anymore.
