From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg freeoffice (softmaker) - sha256 missmatch
Date: Mon, 21 Sep 2020 13:30:03 +0000
Message-ID: <98385.c696115626@nixpkgs.nixlore.dev>
In-Reply-To: <98385@nixpkgs.nixlore.dev>
References: <98385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98385#issuecomment-696115626
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known problem, upstream replaces existing versions when there is a new release:

https://discourse.nixos.org/t/hosting-binary-source-tarballs/5998
https://forum.softmaker.com/viewtopic.php?f=320&t=19327

This is quite a frustrating problem - I don't see these failures, because I the old FreeOffice and Softmaker Office versions in my binary cache and Hydra doesn't build these derivations because they are non-free. If it was a rare occurrence, it would be ok, but there are quite regular updates. I will try to make an update script, hopefully that simplifies maintenance.
