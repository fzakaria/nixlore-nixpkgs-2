From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] awscli: fix
Date: Sun, 02 Jan 2022 09:34:33 +0000
Message-ID: <153136.c1003687974@nixpkgs.nixlore.dev>
In-Reply-To: <153136@nixpkgs.nixlore.dev>
References: <153136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153136#issuecomment-1003687974
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nimbo` will need to be addressed as well

No thanks. `awscli` shouldn't have been in its `propagatedBuildInputs` in the first place because awscli is not a Python module. It also looks like it's not actually used anywhere by nimbo: https://github.com/nimbo-sh/nimbo/search?q=awscli
cc @alexeyre @jozuas
