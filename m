From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Tue, 15 Nov 2022 08:34:06 +0000
Message-ID: <197254.c1314965906@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#issuecomment-1314965906
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what happens when the path already contains `\040` prior to escaping?
do we have to escape these occurrences as well?
