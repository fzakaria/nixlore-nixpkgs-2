From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minidlna: add options for user and group
Date: Sun, 29 Oct 2023 17:08:45 +0000
Message-ID: <176433.rc1375475134@nixpkgs.nixlore.dev>
In-Reply-To: <176433.patch.144f1edb62d4@nixpkgs.nixlore.dev>
References: <176433@nixpkgs.nixlore.dev> <176433.patch.144f1edb62d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176433#discussion_r1375475134
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -107,6 +109,26 @@ in
> [...]
> 
> +  options.services.minidlna.user = mkOption {
> +    type = types.str;
> +    default = defaultUser;
> +    example = "yourUser";
> +    description = ''
> +      The user to run MiniDLNA as.
> +      By default, a user named <literal>${defaultUser}</literal> will be created.

Perhaps this text could make it clearer that changing the user/group means the user/group won't be created anymore?
