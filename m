From: "mirrorwitch" <mirrorwitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pkg/moon-phases
Date: Thu, 05 Oct 2023 09:06:54 +0000
Message-ID: <259030.rc1347065214@nixpkgs.nixlore.dev>
In-Reply-To: <259030.rc1346959027@nixpkgs.nixlore.dev>
References: <259030@nixpkgs.nixlore.dev> <259030.rc1346959027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259030#discussion_r1347065214
X-GitHub-Login: mirrorwitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -30,6 +30,13 @@ in mkLicense lset) ({
>      fullName = "Abstyles License";
>    };
>  
> +  acsl14 = {
> +    fullName = "Anti-Capitalist Software License v1.4";
> +    url = "https://anticapitalist.software/";
> +    free = false;
> +    redistributable = true;

@alyssais 
I do not know the nuances of what counts as "redistributable" in nixpkgs conventions, so I copied the entry for the Hippocratic License 3.0 (licenses.hl3), as the closest analogue in the repo.

If the criterion above holds for the ACSL, shouldn't it hold for the HL too? As I understand it, if you don't comply with the ethical standards outlined in HL section 3, you lose all "rights granted to the Licensee", which by 1.3 include the right to distribution.
