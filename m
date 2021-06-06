From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] nixos/wireless: make wireless.interfaces mandatory
Date: Sun, 06 Jun 2021 23:58:10 +0000
Message-ID: <125917.c855484906@nixpkgs.nixlore.dev>
In-Reply-To: <125917@nixpkgs.nixlore.dev>
References: <125917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125917#issuecomment-855484906
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe we can revert this, and just make it a warning?

Or add `networking.wireless.enable = lib.mkForce false;` suggestion to error.

cc @grahamc curious your opinion
