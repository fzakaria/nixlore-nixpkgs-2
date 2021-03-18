From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skipper: init at 3.2.25.1701
Date: Thu, 18 Mar 2021 23:28:27 +0000
Message-ID: <99233.rc597308646@nixpkgs.nixlore.dev>
In-Reply-To: <99233.patch.fc34784b8dc3@nixpkgs.nixlore.dev>
References: <99233@nixpkgs.nixlore.dev> <99233.patch.fc34784b8dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99233#discussion_r597308646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20944,6 +20944,8 @@ in
>  
>    rhvoice = callPackage ../applications/audio/rhvoice { };
>  
> +  skipper = callPackage ../applications/editors/inventic/skipper.nix {};

```suggestion
  skipper = callPackage ../applications/editors/inventic/skipper.nix { };
```
