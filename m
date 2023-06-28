From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfposter: move out of python-modules fix build pin pypdf2
Date: Wed, 28 Jun 2023 21:55:41 +0000
Message-ID: <240414.c1612157114@nixpkgs.nixlore.dev>
In-Reply-To: <240414@nixpkgs.nixlore.dev>
References: <240414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240414#issuecomment-1612157114
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We cannot use overrides within the python package set, as that causes conflicts when packages introduce different versions of the same package into the same python environment.
> 
> While that might seem unlikely, we don't make exceptions in such cases.

yes, I understand.
From first glance it looks like pdfposter is mean to be used as application,  in which case it probably shouldnt be in python-modules. if thats the case then overrides should be fine.
