From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elmPackages - broken nodejs builds
Date: Thu, 30 Dec 2021 16:45:59 +0000
Message-ID: <152745.c1003104149@nixpkgs.nixlore.dev>
In-Reply-To: <152745@nixpkgs.nixlore.dev>
References: <152745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152745#issuecomment-1003104149
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not know that. That's very helpful, thanks @jerith666

I had a feeling that it must be related to bump of nodejs version. I'm not even sure if node2nix version from does support node 16 - see https://github.com/svanderburg/node2nix/issues/274

I think what we might try is to decouple ourselves from env file defined in node packages.
