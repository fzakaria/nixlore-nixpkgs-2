From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: patch mercurial integration
Date: Sun, 09 Aug 2020 12:23:45 +0000
Message-ID: <94999.rc467577388@nixpkgs.nixlore.dev>
In-Reply-To: <94999.patch.64fde2635554@nixpkgs.nixlore.dev>
References: <94999@nixpkgs.nixlore.dev> <94999.patch.64fde2635554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94999#discussion_r467577388
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/default.nix b/pkgs/applications/version-management/redmine/default.nix
> @@ -21,6 +21,8 @@ in
>  
>      buildInputs = [ rubyEnv rubyEnv.wrappedRuby rubyEnv.bundler ];
>  
> +    patches = [ ./0001-python3.patch ];

let's add this comment here:

```
    # taken from https://www.redmine.org/issues/33784
    # can be dropped when the upstream bug is closed and the fix is present in the upstream release
```
