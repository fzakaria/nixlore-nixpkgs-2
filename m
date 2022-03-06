From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DelayArchitect: init at unstable-2022-01-16
Date: Sun, 06 Mar 2022 11:31:29 +0000
Message-ID: <162426.rc820220115@nixpkgs.nixlore.dev>
In-Reply-To: <162426.patch.4400063cfa87@nixpkgs.nixlore.dev>
References: <162426@nixpkgs.nixlore.dev> <162426.patch.4400063cfa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162426#discussion_r820220115
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1724,6 +1724,8 @@ with pkgs;
>  
>    deltachat-cursed = callPackage ../applications/networking/instant-messengers/deltachat-cursed { };
>  
> +  DelayArchitect = callPackage ../applications/audio/DelayArchitect { };

```suggestion
  delayarchitect = callPackage ../applications/audio/delayarchitect { };
```
I forgot to tell you but this also needs to be lowercase. Not sure if it's a good idea to have the result named `DelayArchitect`, with uppercase letters, either.
