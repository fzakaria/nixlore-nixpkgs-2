From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-agent: remove bad user declaration
Date: Sun, 04 Oct 2020 00:15:20 +0000
Message-ID: <99518.c703180319@nixpkgs.nixlore.dev>
In-Reply-To: <99518@nixpkgs.nixlore.dev>
References: <99518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99518#issuecomment-703180319
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is still wrong. The `ssm-user` is used when you start a _session_ (through AWS Systems Manager > Session Manager) on the instance, even though the daemon runs as `root`.
