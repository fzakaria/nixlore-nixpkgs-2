From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix double quoted strings in meta.description
Date: Fri, 01 Jan 2021 17:21:58 +0000
Message-ID: <108099.c753347311@nixpkgs.nixlore.dev>
In-Reply-To: <108099@nixpkgs.nixlore.dev>
References: <108099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108099#issuecomment-753347311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ###### Things done
> ```
> $  git ls-files | grep pkgs | xargs sed -i -e -E "s#description.*''(.*)''#description = \"\1\"#g"
> ```

I am going to include this in nüchtos.
