From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos xfce: fix eval by avoiding package alias
Date: Wed, 04 May 2022 20:50:05 +0000
Message-ID: <171574.c1117925437@nixpkgs.nixlore.dev>
In-Reply-To: <171574@nixpkgs.nixlore.dev>
References: <171574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171574#issuecomment-1117925437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would rather just revert the rename until we have time to discuss that, see [#170952 (comment)](https://github.com/NixOS/nixpkgs/pull/170952#discussion_r862346215).

It fits all the other networkmanager plugins and it does not really matter that it is technically another project, it's just confusing if it uses a different naming scheme.

---

Naming discussions can take forever, so my call is to fix eval right now and later decide how to name networkmanager things. At least right now it is more consistent than before.
