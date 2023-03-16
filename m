From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: sensible test timeouts
Date: Thu, 16 Mar 2023 15:44:33 +0000
Message-ID: <216658.c1472227013@nixpkgs.nixlore.dev>
In-Reply-To: <216658@nixpkgs.nixlore.dev>
References: <216658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216658#issuecomment-1472227013
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular, `nixos:staging*-small` jobsets are rather hard to use.  They really work well only after some other jobset finishes all expensive builds first.
