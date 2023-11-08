From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser-qt5: replace qt5.qutebrowser
Date: Wed, 08 Nov 2023 05:15:39 +0000
Message-ID: <251671.c1801100725@nixpkgs.nixlore.dev>
In-Reply-To: <251671@nixpkgs.nixlore.dev>
References: <251671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251671#issuecomment-1801100725
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Indeed, the difference between `python310Packages` and `python311Packages` is _precisely_ which version of python your python-using package uses.
> 
> Python programs are not supposed to be in pythonPackages, only modules.

Can you imagine how bonkers it would be if every package that depended on python had three top-level variations?

- `pytorch`
- `pytorch-python310`
- `pytorch-python311`

... and people had to deal with the version that works for them being renamed from `pytorch` to `pytorch-python310` while the `python311` bugs in `pytorch` got sorted out?
