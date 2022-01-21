From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Fri, 21 Jan 2022 15:15:13 +0000
Message-ID: <155851.c1018599846@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1018599846
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>My current workaround for slashy systems is to add them to the `systems` list of the thing that is being depended on. So, `nyxt` depends on `iolib/pathname` then I set `iolibs.systems` to ` [ "iolib" "iolib/pathname" ]`

Presumably, if you already grab the tarballs in the generator, you can as well unpack them and obtain the list of such systems, right?
