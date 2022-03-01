From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio: init at 3.5.1
Date: Tue, 01 Mar 2022 17:12:26 +0000
Message-ID: <161222.rc816977092@nixpkgs.nixlore.dev>
In-Reply-To: <161222.patch.e1edefa15766@nixpkgs.nixlore.dev>
References: <161222@nixpkgs.nixlore.dev> <161222.patch.e1edefa15766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161222#discussion_r816977092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/febio/default.nix b/pkgs/development/libraries/febio/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "FEBio";
> +  version = "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "febiosoftware";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256:187s4lyzr806xla3smq3lsvj3f6wxlhfkban89w0fnyfmfb8w9am";

```suggestion
    sha256 = "187s4lyzr806xla3smq3lsvj3f6wxlhfkban89w0fnyfmfb8w9am";
```
