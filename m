From: "junyi-hou" <junyi-hou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an authentication plugin to cyrus sasl for XOAUTH2
Date: Thu, 14 Jan 2021 19:59:41 +0000
Message-ID: <108480.c760442482@nixpkgs.nixlore.dev>
In-Reply-To: <108480@nixpkgs.nixlore.dev>
References: <108480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108480#issuecomment-760442482
X-GitHub-Login: junyi-hou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second this. A simple `mkDerivation` cannot do the trick because `cyrus-sasl-xoauth2` will look for `/usr/lib/sasl2`. Can we override this with `${cyrus-sasl}/lib/sasl2` using, say, a patch to the original package?
