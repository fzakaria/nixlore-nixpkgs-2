From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-agent: correctly declare user
Date: Sat, 03 Oct 2020 23:55:03 +0000
Message-ID: <99053.c703178740@nixpkgs.nixlore.dev>
In-Reply-To: <99053@nixpkgs.nixlore.dev>
References: <99053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99053#issuecomment-703178740
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening: the Amazon Linux 2 images on EC2 don't use an `ssm-user`; they run `ssm-agent` as root. We may as well do the same.
