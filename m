From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse: allow omitting `trusted_key_servers[].verify_keys`
Date: Fri, 19 May 2023 13:44:56 +0000
Message-ID: <232837.rc1198976850@nixpkgs.nixlore.dev>
In-Reply-To: <232837.patch.d212ec13b890@nixpkgs.nixlore.dev>
References: <232837@nixpkgs.nixlore.dev> <232837.patch.d212ec13b890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232837#discussion_r1198976850
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -644,29 +645,10 @@ in {
> [...]
>                  };
>                });
>                default = [ {
>                  server_name = "matrix.org";
> -                verify_keys = {
> -                  "ed25519:auto" = "Noi6WqcDj0QmPxCNQqgezwTlBKrfqehY1u2FyWP9uYw";
> -                };
>                } ];

https://github.com/matrix-org/synapse/blob/1e89976b268c296e1fd8fface36ade29c0354254/docker/conf/homeserver.yaml#L179C1-L183

we should probably keep that as is
