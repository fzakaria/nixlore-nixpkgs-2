From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holochain-launcher: init at 0.6.0
Date: Fri, 26 Aug 2022 12:42:18 +0000
Message-ID: <188265.rc956003035@nixpkgs.nixlore.dev>
In-Reply-To: <188265.r1086895716@nixpkgs.nixlore.dev>
References: <188265@nixpkgs.nixlore.dev> <188265.r1086895716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188265#discussion_r956003035
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/holochain-launcher-bin/default.nix b/pkgs/applications/misc/holochain-launcher-bin/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +let
> +  version = "0.5.1";
> +in
> +
> +stdenv.mkDerivation {
> +  name = "holochain_launcher_bin";

```suggestion
  name = "holochain-launcher";
```
