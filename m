From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: Use appropriate targetPlatform
Date: Sun, 07 Mar 2021 03:08:02 +0000
Message-ID: <115296.c792185230@nixpkgs.nixlore.dev>
In-Reply-To: <115296@nixpkgs.nixlore.dev>
References: <115296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115296#issuecomment-792185230
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than using `pkgsHostTarget`, we should just use `hostPlatform` I think. Interpreters don't really have a target platform, and I don't think we really have "target" anything with the python infra, for example.
