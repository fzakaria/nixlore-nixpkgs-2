From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Fri, 26 Jul 2024 16:17:14 +0000
Message-ID: <253154.c2253082722@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-2253082722
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think going for a boolean pyproject was a mistake and format enum better reflects the variety of options.

Maybe so. However, I think it is a good idea to provide information about the hooks so that users can use them, not just for wheels.
In most cases (i.e. pyproject = true), they should be used by buildPythonPackage/Application, but sometimes I want to use them directly when using cmake or other build systems.
That is, if pyproject = false, then hooks can be used as needed.
