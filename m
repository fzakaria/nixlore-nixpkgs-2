From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autocomplete: init at 21.09.22
Date: Tue, 19 Oct 2021 09:27:19 +0000
Message-ID: <142186.rc731669770@nixpkgs.nixlore.dev>
In-Reply-To: <142186.patch.536f7a87111a@nixpkgs.nixlore.dev>
References: <142186@nixpkgs.nixlore.dev> <142186.patch.536f7a87111a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142186#discussion_r731669770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-autocomplete/default.nix b/pkgs/shells/zsh/zsh-autocomplete/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "zsh-autocomplete";
> +  version = "21.09.22";
> +
> +  src = fetchFromGitHub {
> +    owner = "marlonrichert";
> +    repo = "zsh-autocomplete";
> +    rev = "${version}";

```suggestion
    rev = version;
```
