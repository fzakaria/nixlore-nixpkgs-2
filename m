From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: update 2022-02-14
Date: Mon, 14 Feb 2022 03:49:16 +0000
Message-ID: <159931.rc805487048@nixpkgs.nixlore.dev>
In-Reply-To: <159931.patch.0f070db6ec9d@nixpkgs.nixlore.dev>
References: <159931@nixpkgs.nixlore.dev> <159931.patch.0f070db6ec9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159931#discussion_r805487048
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -466,10 +466,10 @@
> [...]
> -    "rev": "v4.9.0",
> -    "sha256": "0h61wldnjmmqfhjxvjf6jh0h6v22zx7rmff48pw1dyir19di7mdr",
> -    "vendorSha256": "183j20my61mqhch87cn455l938jqx4ssbnv8yl416i6bxgcpy6f9",
> -    "version": "4.9.0"
> +    "rev": "v5.0.0-beta.1",
> +    "sha256": "1dskbwa10dmj5fdw0wplby6hhcvxri68jlg34966mqx8pas3zsxy",
> +    "vendorSha256": "13f7841i14b5n5iabqky7694mbqg95f0cvaygapczki5lf2j7fqy",
> +    "version": "5.0.0-beta.1"

@zimbatm Do you think we should start filtering pre-release versions? I had hoped we wouldn't need to bother with that but it seems like a lot of upstreams don't realise that the registry is picking up new tags as latest even if they are pre-release on github.
