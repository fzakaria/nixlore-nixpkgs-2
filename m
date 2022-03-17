From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/switch-to-configuration: Major script cleanup
Date: Thu, 17 Mar 2022 19:54:04 +0000
Message-ID: <164034.rc829446823@nixpkgs.nixlore.dev>
In-Reply-To: <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev> <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034#discussion_r829446823
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -95,41 +112,56 @@
> [...]
>          $res->{$id} = { load => $load_state, state => $active_state, substate => $sub_state };
>      }
>      return $res;
>  }
>  
> -# Returns whether a systemd unit is active
> +# Asks the currently running systemd instance whether a unit is currently active.
> +# Takes the name of the unit as argument and returns a bool whether the unit is active or not.

```suggestion
# Takes the name of the unit as an argument and returns a bool whether the unit is active or not.
```
