From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: unmaintain & mark as insecure
Date: Sat, 05 Jun 2021 08:07:20 +0000
Message-ID: <125732.rc645959712@nixpkgs.nixlore.dev>
In-Reply-To: <125732.patch.e2a15cd395f1@nixpkgs.nixlore.dev>
References: <125732@nixpkgs.nixlore.dev> <125732.patch.e2a15cd395f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125732#discussion_r645959712
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -21,8 +21,11 @@ in mkRambox rec {
> [...]
>      homepage = "https://rambox.pro";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ ma27 ];
> +    maintainers = with maintainers; [ ];
>      platforms = ["i686-linux" "x86_64-linux"];
>      hydraPlatforms = [];
> +    knownVulnerabilities = [
> +      "Electron 7.2.4 is EOL and contains at least the following vulnerabilities: CVE-2020-6458, CVE-2020-6460 and more (https://www.electronjs.org/releases/stable?version=7)"

```suggestion
      "Electron 7.2.4 is EOL and contains at least the following vulnerabilities: CVE-2020-6458, CVE-2020-6460 and more (https://www.electronjs.org/releases/stable?version=7). Consider switching to ferdi."
```
