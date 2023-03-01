From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/opentracker: add declarative configuration
Date: Wed, 01 Mar 2023 10:27:53 +0000
Message-ID: <162013.c1449813462@nixpkgs.nixlore.dev>
In-Reply-To: <162013@nixpkgs.nixlore.dev>
References: <162013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162013#issuecomment-1449813462
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need to rebuild the package for every config change? Is there no config file, envs, etc?

Yes, enabling/disabling features is mostly done at compile time. <https://erdgeist.org/arts/software/opentracker/index/#build-instructions>
