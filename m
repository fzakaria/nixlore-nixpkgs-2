From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Don't default to nogroup for the primary group of users.
Date: Mon, 16 Aug 2021 19:35:17 +0000
Message-ID: <133166.c899766772@nixpkgs.nixlore.dev>
In-Reply-To: <133166@nixpkgs.nixlore.dev>
References: <133166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133166#issuecomment-899766772
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as I understand, root group for setuid and root user for setgid should be best. These should not be written at all anyway, and they only work because they are world readable/executable.
