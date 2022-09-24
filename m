From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] nixosTest: make modular
Date: Sat, 24 Sep 2022 12:15:33 +0000
Message-ID: <191540.rc979235128@nixpkgs.nixlore.dev>
In-Reply-To: <191540.patch.3ce417937435@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev> <191540.patch.3ce417937435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540#discussion_r979235128
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -121,7 +182,7 @@ The following methods are available on machine objects:
>      least one will be returned.
>  
>      ::: {.note}
> -    This requires passing `enableOCR` to the test attribute set.
> +    This requires [`enableOCR`](#opt-enableOCR) to be set to `true`.

This seems unrelated. It's correct though so I don't mind.
