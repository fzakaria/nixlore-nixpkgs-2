From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: enable multiple paths per entry
Date: Tue, 28 Dec 2021 23:46:36 +0000
Message-ID: <152223.c1002324818@nixpkgs.nixlore.dev>
In-Reply-To: <152223@nixpkgs.nixlore.dev>
References: <152223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152223#issuecomment-1002324818
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of `/var/log/{wtmp,btmp}` existing by default and growing indefinitely over time, there's a case to be made about enabling `services.logrotate.enable` by default.
