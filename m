From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Thu, 05 May 2022 20:18:14 +0000
Message-ID: <170726.rc866281911@nixpkgs.nixlore.dev>
In-Reply-To: <170726.patch.0ffb521ac872@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev> <170726.patch.0ffb521ac872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#discussion_r866281911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
> @@ -1,37 +1,41 @@
> [...]
> +  # Project has a dummy test
>    doCheck = false;
>  
>    meta = with lib; {
>      description = "Linux command-line client for ProtonVPN";
>      homepage = "https://github.com/protonvpn/linux-cli";
> -    maintainers = with maintainers; [ jtcoolen jefflabonte shamilton ];
> +    maintainers = with maintainers; [jtcoolen jefflabonte shamilton];

```suggestion
    maintainers = with maintainers; [ jtcoolen jefflabonte shamilton ];
```
that is actually the standard formatting.
