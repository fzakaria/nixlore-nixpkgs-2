From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tblite: init at 0.3.0
Date: Thu, 16 Mar 2023 15:34:24 +0000
Message-ID: <221291.c1472209859@nixpkgs.nixlore.dev>
In-Reply-To: <221291@nixpkgs.nixlore.dev>
References: <221291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221291#issuecomment-1472209859
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I consider simply removing the aarch64 support in meta for now?

IMHO, this is ok here. These packages are most likely to be used on x86_64-linux (and probably even untested by the developers on aarch64?).
