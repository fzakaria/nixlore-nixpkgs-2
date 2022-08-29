From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SickGear is missing some "optional" dependencies
Date: Mon, 29 Aug 2022 03:47:42 +0000
Message-ID: <169182.c1229726452@nixpkgs.nixlore.dev>
In-Reply-To: <169182@nixpkgs.nixlore.dev>
References: <169182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169182#issuecomment-1229726452
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only problem I can see is that unrar is unfree.... Just looking through the [source](https://github.com/SickGear/SickGear/blob/0fdde84c1a6518a9bb7f2a935550c846ee89f7ad/lib/rarfile_py3/rarfile.py#L109), it looks like it can also use bsdtar from libarchive.... so I'm not sure the best way to handle it.
