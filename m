From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: allow ExecStartPre additions
Date: Thu, 09 Feb 2023 01:31:37 +0000
Message-ID: <215407.c1423482021@nixpkgs.nixlore.dev>
In-Reply-To: <215407@nixpkgs.nixlore.dev>
References: <215407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215407#issuecomment-1423482021
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's true, I can't disagree. On an other hand, permitting to add `ExecStartPre` directives can't be a bad thing either. Adding a prestart hook is often useful, and not having this possibility can [make customising things hard](https://discourse.nixos.org/t/how-to-append-string-to-existing-value-from-a-module/24335/2). What do you think?
