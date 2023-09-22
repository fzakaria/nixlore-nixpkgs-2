From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: run newuidmap/newgidmap from PATH
Date: Fri, 22 Sep 2023 05:58:40 +0000
Message-ID: <255988.c1730844212@nixpkgs.nixlore.dev>
In-Reply-To: <255988@nixpkgs.nixlore.dev>
References: <255988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255988#issuecomment-1730844212
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, newuidmap is not even used if you are root; nsjail just writes directly to /proc/<pid>/uid_map.

Ah sorry, I thought that the current full path is to manipulate UID maps when root runs `nsjail`.
