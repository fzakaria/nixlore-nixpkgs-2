From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starlark: init at unstable-2022-03-02
Date: Sun, 06 Mar 2022 00:36:25 +0000
Message-ID: <160850.rc820162972@nixpkgs.nixlore.dev>
In-Reply-To: <160850.patch.16fae8b675c4@nixpkgs.nixlore.dev>
References: <160850@nixpkgs.nixlore.dev> <160850.patch.16fae8b675c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160850#discussion_r820162972
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/starlark/default.nix b/pkgs/development/interpreters/starlark/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "starlark-go";
> +    rev = "c55a923347b1ca17cb609b1570187075c6bb911f";
> +    sha256 = "sha256-Str7PKQqbI0SniRJDompwlshHmC299EZzqEb4pYsd+8=";
> +  };
> +
> +  vendorSha256 = "sha256-lgL5o3MQfZekZ++BNESwV0LeoTxwEZfziQAe99zm4RY=";

```suggestion
  version = "unstable-2022-03-02";

  src = fetchFromGitHub {
    owner = "google";
    repo = "starlark-go";
    rev = "5411bad688d12781515a91cc032645331b4fc302";
    sha256 = "sha256-JNsGyGlIVMS5w0W4jHVsrPqqNms3Xfpa4n/XcEWqt6I=";
  };

  vendorSha256 = "sha256-lgL5o3MQfZekZ++BNESwV0LeoTxwEZfziQAe99zm4RY=";
```
This should be an update to the latest version.
