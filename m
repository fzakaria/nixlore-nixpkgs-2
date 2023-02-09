From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: allow ExecStartPre additions
Date: Thu, 09 Feb 2023 01:44:11 +0000
Message-ID: <215407.c1423490000@nixpkgs.nixlore.dev>
In-Reply-To: <215407@nixpkgs.nixlore.dev>
References: <215407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215407#issuecomment-1423490000
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No! But all options set with the module's `jq` call are options configurable by the module, so overriding them after setting them indirectly shouldn't make sense. And to be clear about it, `ExecStartPre` can serve other purposes than overriding the conf.

Nevertheless, I'm in favor of implementing `services.onlyoffice.settings`, but I won't do this today :)
