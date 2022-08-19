From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/*: even more options doc md conversions
Date: Fri, 19 Aug 2022 15:27:24 +0000
Message-ID: <186754.rc950314527@nixpkgs.nixlore.dev>
In-Reply-To: <186754.rc950313008@nixpkgs.nixlore.dev>
References: <186754@nixpkgs.nixlore.dev> <186754.rc950313008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186754#discussion_r950314527
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -752,8 +751,7 @@ in {
>          description = ''
>            The number of worker processes Puma should spawn. This
>            controls the amount of parallel Ruby code can be
> -          executed. GitLab recommends <quote>Number of CPU cores -
> -          1</quote>, but at least two.
> +          executed. GitLab recommends <literal>Number of CPU cores - 1</literal>, but at least two.

Maybe just reword it in a followup? Something like "one less than the number of CPU cores, but no less than two".
