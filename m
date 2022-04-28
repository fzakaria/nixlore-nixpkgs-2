From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnumake:_move_$out/include/gnumake.h_to_dev_out?= =?utf-8?q?put,_remove_default_in=E2=80=A6?=
Date: Thu, 28 Apr 2022 14:22:33 +0000
Message-ID: <170712.c1112269692@nixpkgs.nixlore.dev>
In-Reply-To: <170712@nixpkgs.nixlore.dev>
References: <170712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170712#issuecomment-1112269692
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > why does make care about include directories in the first place
> 
> I don't know.

Then we need to find out first. It would be pretty bad if it turns out it is actually needed for something and by removing it we break such a corner-stone package.
