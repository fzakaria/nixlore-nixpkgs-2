From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 3.4.0 -> 4.0.0
Date: Wed, 20 Jan 2021 16:16:28 +0000
Message-ID: <106176.c763746027@nixpkgs.nixlore.dev>
In-Reply-To: <106176@nixpkgs.nixlore.dev>
References: <106176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106176#issuecomment-763746027
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like k3d should just use latest less a flag or envvar is set to a specific version. Or if a full docker image is specified by a flag or envvar use that instead.

But you can already specify the image version in the CLI, isn't it? With the `--image` argument. IMO, makes sense to use the latest version, but I think it is better to stick to the same version used upstream. Envvars would be nice, but not supported by k3d. But they added support for a config file, you can use that to always use the latest version 

Other than that, 4.0.0 was released! Let's merge this
