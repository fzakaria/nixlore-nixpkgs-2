From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Fri, 17 Mar 2023 14:27:38 +0000
Message-ID: <167863.rc1140309108@nixpkgs.nixlore.dev>
In-Reply-To: <167863.rc1131903385@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev> <167863.rc1131903385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#discussion_r1140309108
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
> @@ -1,82 +1,111 @@
> [...]
> +## no critic(RegularExpressions::RequireExtendedFormatting)
> +## no critic(RegularExpressions::RequireDotMatchAnything)
> +
> +my $etc = $ARGV[0];
> +if ($etc eq "") {
> +    die("This script must be called with an argument which expresses the new /etc directory in the nix store");
> +}
>  my $static = "/etc/static";

Not sure if this really makes it better perl code as i am not an expert, i added it anyways, thanks for the review:)
