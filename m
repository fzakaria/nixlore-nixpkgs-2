From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Mon, 06 Nov 2023 18:05:39 +0000
Message-ID: <233892.rc1383755210@nixpkgs.nixlore.dev>
In-Reply-To: <233892.r1715864420@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev> <233892.r1715864420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#discussion_r1383755210
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hare-ev/default.nix b/pkgs/development/libraries/hare-ev/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  doCheck = true;
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = with lib; {
> +    description = "an event loop for Hare programs";

```suggestion
    description = "Event loop for Hare programs";
```
`meta.description` should start with a capital letter.
