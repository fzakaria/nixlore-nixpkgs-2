From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Sun, 19 Mar 2023 14:20:41 +0000
Message-ID: <180469.rc1141374279@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1141374279
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "authelia";
> +    repo = "authelia";
> +    rev = "v${version}";
> +    sha256 = "sha256-xsdBnyPHFIimhp2rcudWqvVR36WN4vBXbxRmvgqMcDw=";
> +  };
> +  vendorSha256 = "sha256-mzGE/T/2TT4+7uc2axTqG3aeLMnt1r9Ya7Zj2jIkw/w=";

```suggestion

  vendorHash = "sha256-mzGE/T/2TT4+7uc2axTqG3aeLMnt1r9Ya7Zj2jIkw/w=";
```
