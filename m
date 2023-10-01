From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 06:50:55 +0000
Message-ID: <255688.rc1342086822@nixpkgs.nixlore.dev>
In-Reply-To: <255688.r1651846594@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.r1651846594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1342086822
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yunfaavatar/default.nix b/pkgs/applications/misc/yunfaavatar/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "yunfaavatar";
> +  version = "unstable-2023-09-17";
> +
> +  src = fetchFromGitHub {
> +    owner = "yunfachi";
> +    repo = "yunfaAvatar";
> +    rev = "bf8ea66e981712e5201aeea49fa005836408f45f";

```suggestion
    rev = version;
```
