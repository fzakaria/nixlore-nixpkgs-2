From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mupdf is built without clipboard or unicode input support
Date: Wed, 14 Sep 2022 14:59:25 +0000
Message-ID: <191164.c1246899307@nixpkgs.nixlore.dev>
In-Reply-To: <191164@nixpkgs.nixlore.dev>
References: <191164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191164#issuecomment-1246899307
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that feature needs the thirdparty freeglut:


https://github.com/ArtifexSoftware/thirdparty-freeglut/commit/2ba99eb5264fcc0c3c817dc515aef4b630b419b1#diff-278200a05de757c016a8c1e45e7ad3486638b191f2b0e09e9a6b916c45b28049R123

https://github.com/ArtifexSoftware/mupdf/blob/7cf371e59bcfae528681bb343df65ae83d64472b/platform/gl/gl-ui.c#L449-L453
