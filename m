From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SFTP deployment is boken in JetBrains IDEs on unstable (since 2022.2 versions)
Date: Thu, 01 Sep 2022 16:44:48 +0000
Message-ID: <189298.c1234530186@nixpkgs.nixlore.dev>
In-Reply-To: <189298@nixpkgs.nixlore.dev>
References: <189298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189298#issuecomment-1234530186
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It would be great to have a parameter allowing overwriting the version. Something like:

You can `overrideAttrs` to override version/src attributes.
