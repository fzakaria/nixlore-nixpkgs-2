From: "cstrahan-blueshift" <cstrahan-blueshift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools: disable -pie when -r or -Ur are used
Date: Tue, 06 Jul 2021 19:07:11 +0000
Message-ID: <128674.c875012193@nixpkgs.nixlore.dev>
In-Reply-To: <128674@nixpkgs.nixlore.dev>
References: <128674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128674#issuecomment-875012193
X-GitHub-Login: cstrahan-blueshift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this also check for `-i`?

> -i  Perform an incremental link (same as option -r).
