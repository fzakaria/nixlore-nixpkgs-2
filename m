From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Mon, 25 Jan 2021 13:59:59 +0000
Message-ID: <110571.c766835458@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#issuecomment-766835458
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s a conflict in `squashfsTools` because lz4 support recently became unconditional, and it touched related lines.
