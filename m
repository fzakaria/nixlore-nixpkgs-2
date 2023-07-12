From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Wed, 12 Jul 2023 15:27:46 +0000
Message-ID: <242084.c1632753792@nixpkgs.nixlore.dev>
In-Reply-To: <242084@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#issuecomment-1632753792
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running it with the built-in sqlite thing and I don't have snapshots as simple solution available in my environment

That's a nonstandard config that isn't directly exposed by the module. So I don't think the module needs to be tailored to this use case. 

@ctheune, what do you think of adding a service template to the docs, [as suggested above](https://github.com/NixOS/nixpkgs/pull/242084#issuecomment-1627703806)?
This is helpful for users that need regular or simple one-off doc exports.
