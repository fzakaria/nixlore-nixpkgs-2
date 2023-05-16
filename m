From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible-lint: 6.15.0 -> 6.16.0; ansible-compat: 4.0.2 -> 4.0.4; remove ansible-lint and ansible-doctor from python-modules
Date: Tue, 16 May 2023 10:23:12 +0000
Message-ID: <232115.c1549398013@nixpkgs.nixlore.dev>
In-Reply-To: <232115@nixpkgs.nixlore.dev>
References: <232115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232115#issuecomment-1549398013
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, 1 minute too late :/

I'd suggest moving to the just released version [v6.16.1](https://github.com/ansible/ansible-lint/releases/tag/v6.16.1) of ansible-lint. This version relaxes the dependency to ruamel-yaml and we could probably get rid of the `pythonRelaxDeps` part.
