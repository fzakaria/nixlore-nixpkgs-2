From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datalad: 0.16.5 -> 0.18.3; unbreak
Date: Mon, 24 Apr 2023 08:38:48 +0000
Message-ID: <226027.rc1174963468@nixpkgs.nixlore.dev>
In-Reply-To: <226027.patch.206cde956fc1@nixpkgs.nixlore.dev>
References: <226027@nixpkgs.nixlore.dev> <226027.patch.206cde956fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226027#discussion_r1174963468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/datalad/default.nix b/pkgs/applications/version-management/datalad/default.nix
> @@ -66,15 +69,19 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  pythonImportsCheck = [ "datalad" ];
> +
>    meta = with lib; {
>      description = "Keep code, data, containers under control with git and git-annex";
>      homepage = "https://www.datalad.org";
>      license = licenses.mit;
>      maintainers = with maintainers; [ renesat ];
> +    mainProgram = "datalad";

```suggestion
```
That is the default
