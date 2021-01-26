From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't `createHome` for the `hydra` user
Date: Tue, 26 Jan 2021 16:23:40 +0000
Message-ID: <110722.rc564646527@nixpkgs.nixlore.dev>
In-Reply-To: <110722.rc563402023@nixpkgs.nixlore.dev>
References: <110722@nixpkgs.nixlore.dev> <110722.rc563402023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110722#discussion_r564646527
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -231,7 +231,6 @@ in
>      users.users.hydra =
>        { description = "Hydra";
>          group = "hydra";
> -        createHome = true;
>          home = baseDir;

@aanderse: I ended up going with the comment suggested by @cole-h for now, mainly because it's still not clear to me why using `createHome` causes issues in general
