From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: revert change to RuntimeDirectoryMode
Date: Mon, 17 Jul 2023 16:46:15 +0000
Message-ID: <242863.c1638505448@nixpkgs.nixlore.dev>
In-Reply-To: <242863@nixpkgs.nixlore.dev>
References: <242863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242863#issuecomment-1638505448
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius @mweinelt @Janik-Haag just to be clear, you prefer this PR as solution, correct?

I just thought about this and I decided, that I don't have a strong opinion about which approach I prefer, but we should agree on a solution because we have to do _something_ since upgrading and wondering why the reverse proxy can't talk to the socket anymore is rather unpleasant.
