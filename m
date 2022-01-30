From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinegrow: init at 6.3
Date: Sun, 30 Jan 2022 01:14:57 +0000
Message-ID: <157304.rc795112050@nixpkgs.nixlore.dev>
In-Reply-To: <157304.patch.bee69bbc15aa@nixpkgs.nixlore.dev>
References: <157304@nixpkgs.nixlore.dev> <157304.patch.bee69bbc15aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157304#discussion_r795112050
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pinegrow/default.nix b/pkgs/applications/editors/pinegrow/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, gtk3
> +, wrapGAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "pinegrow";
> +
> +  version = "6.3";

```suggestion
  pname = "pinegrow";
  version = "6.3";
```
