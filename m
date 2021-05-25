From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:17:58 +0000
Message-ID: <124435.rc639269949@nixpkgs.nixlore.dev>
In-Reply-To: <124435@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639269949
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/conduit.nix b/nixos/tests/conduit.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  name = "conduit";
> +
> +in {
> +
> +
> +  nodes = {
> +    serverconduit = args: {

```suggestion
    conduit = args: {
```

This should be clear enough, no?
