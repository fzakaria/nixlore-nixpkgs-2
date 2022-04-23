From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: unconditionally disable pie
Date: Sat, 23 Apr 2022 15:03:58 +0000
Message-ID: <169212.c1107517384@nixpkgs.nixlore.dev>
In-Reply-To: <169212@nixpkgs.nixlore.dev>
References: <169212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169212#issuecomment-1107517384
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hostPlatform.isMusl` in glibc derivation seem weird even by itself.
