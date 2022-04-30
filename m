From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup.service fails to enable enabled apps
Date: Sat, 30 Apr 2022 03:46:30 +0000
Message-ID: <170720.c1113905002@nixpkgs.nixlore.dev>
In-Reply-To: <170720@nixpkgs.nixlore.dev>
References: <170720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170720#issuecomment-1113905002
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think passing the `--force` option is the correct fix, going by that comment.
> Try to enable apps (don't fail when one of them cannot be enabled , eg. due to incompatible version)

To me, that means simply ignore any errors.
