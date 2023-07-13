From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: allow setuid/setgid syscalls
Date: Thu, 13 Jul 2023 14:54:06 +0000
Message-ID: <103910.c1634391448@nixpkgs.nixlore.dev>
In-Reply-To: <103910@nixpkgs.nixlore.dev>
References: <103910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103910#issuecomment-1634391448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ran into a similar problem with nullmailer and sendmail and it turns out that either we would need to reduce the hardening of gitea to almost zero or as an alternative use #231673 in combination with giving gitea the nullmailer group. Since this PR is quite old, stale and would require more work I am going to close it.
