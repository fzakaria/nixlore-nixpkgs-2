From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost178: init at 1.78.0
Date: Sun, 27 Mar 2022 13:18:57 +0000
Message-ID: <161568.c1079930390@nixpkgs.nixlore.dev>
In-Reply-To: <161568@nixpkgs.nixlore.dev>
References: <161568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161568#issuecomment-1079930390
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just about merging.  Also about who will be dealing with all the packages that break after trying to switch them to a different boost version.  (Even if it's usually "just" switching them back individually.)

Maybe you'd better separate the addition (easy to master) and switching many packages to it.
