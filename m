From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests: set default system certificate path
Date: Fri, 31 Jul 2020 18:49:43 +0000
Message-ID: <94024.c667297437@nixpkgs.nixlore.dev>
In-Reply-To: <94024@nixpkgs.nixlore.dev>
References: <94024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94024#issuecomment-667297437
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes setting the environment variable is an option, but curl already accepts the certificate (because we teach it to respect global certificates), so I would expect python utilities to do the same...
