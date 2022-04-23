From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.16 -> 5.17
Date: Sat, 23 Apr 2022 07:23:34 +0000
Message-ID: <165224.c1107410164@nixpkgs.nixlore.dev>
In-Reply-To: <165224@nixpkgs.nixlore.dev>
References: <165224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165224#issuecomment-1107410164
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think some risk remains due to the headers being propagated by glibc, but I guess we'll see and in the worst case revert.
