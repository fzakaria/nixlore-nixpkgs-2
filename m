From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add ssh-agent socket support in programs.ssh.startAgent
Date: Wed, 25 Nov 2026 21:11:39 +0000
Message-ID: <169155.c7174738023@nixpkgs.nixlore.dev>
In-Reply-To: <169155@nixpkgs.nixlore.dev>
References: <169155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169155#issuecomment-7174738023
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


- Use `ssh-agent -D` with `Type = "simple"`, without `-a` or the socket-unlinking `ExecStartPre`; the current command ignores systemd's activation socket.
