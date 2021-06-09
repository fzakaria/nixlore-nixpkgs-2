From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli{-unstable}: move to `-bin`
Date: Wed, 09 Jun 2021 13:32:20 +0000
Message-ID: <126363.c857697540@nixpkgs.nixlore.dev>
In-Reply-To: <126363@nixpkgs.nixlore.dev>
References: <126363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126363#issuecomment-857697540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no convention that adds ``-bin`` to all packages that are not build from source. This is only done if there are two package with the same name and one is build from source right now.

Also this should be tracked through meta ideally to avoid many unnecessary renames and throws for people.
