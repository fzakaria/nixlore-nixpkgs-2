From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Thu, 28 Apr 2022 09:05:42 +0000
Message-ID: <169966.c1111948442@nixpkgs.nixlore.dev>
In-Reply-To: <169966@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#issuecomment-1111948442
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should compile now on unstable branch, i removed gksu related wrappers,symlinks and it seems that vmware-gksu library and executable is dead code and was replaced completely by pkexec. If anyone knows for what purpose it is still included in this version of Workstation please tell.
