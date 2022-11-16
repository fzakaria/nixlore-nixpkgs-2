From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom: 9.1 -> 10
Date: Wed, 16 Nov 2022 19:04:36 +0000
Message-ID: <201535.c1317529361@nixpkgs.nixlore.dev>
In-Reply-To: <201535@nixpkgs.nixlore.dev>
References: <201535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201535#issuecomment-1317529361
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will need to remove `services.picom.experimentalBackends` option since the `--experimental-backends` argument will error out the service after this is merged. But I think the easiest way to do it is to merge this PR and open another one fixing the service.
