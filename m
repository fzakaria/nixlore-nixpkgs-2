From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beamerpresenter: 0.2.3 -> 0.2.4
Date: Sat, 09 Sep 2023 00:27:38 +0000
Message-ID: <254116.rc1320439644@nixpkgs.nixlore.dev>
In-Reply-To: <254116.patch.b6fe1254b211@nixpkgs.nixlore.dev>
References: <254116@nixpkgs.nixlore.dev> <254116.patch.b6fe1254b211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254116#discussion_r1320439644
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
> @@ -27,13 +28,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "stiglers-eponym";
>      repo = "BeamerPresenter";
> -    rev = "dd41a00b3c6c8b881fa62945165c965634df66f0";
> -    sha256 = "11yj1zl8hdnqbynkbyzg8kwyx1jl8c87x8f8qyllpk0s6cg304d0";
> +    rev = "v${version}";
> +    sha256 = "1zypzmkiwc14b9224nr37y7wviasirmwhfmifb7q1b33877g41ji";

```suggestion
    hash = "1zypzmkiwc14b9224nr37y7wviasirmwhfmifb7q1b33877g41ji";
```
