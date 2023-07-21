From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 07:59:20 +0000
Message-ID: <244477.c1645170166@nixpkgs.nixlore.dev>
In-Reply-To: <244477@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645170166
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (by leveraging systemd credentials, the file can be owned by root)

> Perhaps both options have their value then. And credentials could get better explanations and/or restriction on only variables suffixed by _FILE. What do you think?

In this case, there would be no difference between the existing facility (`environmentFile`) and you proposal. The source for `environmentFile` can already (and should) be owned as root with limited permissions. As such it still achieves the same thing. You can also add as many variables as you like to the file. Is there another difference I am overlooking?
