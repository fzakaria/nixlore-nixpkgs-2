From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Thu, 30 Jun 2022 08:20:14 +0000
Message-ID: <161596.rc910743951@nixpkgs.nixlore.dev>
In-Reply-To: <161596.patch.dee64ca3c55d@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev> <161596.patch.dee64ca3c55d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#discussion_r910743951
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/precise-runner/default.nix b/pkgs/development/python-modules/precise-runner/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "precise_runner"
> +  ];
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "";

```suggestion
    description = "Wrapper to use Mycroft Precise Wake Word Listener";
    homepage = "https://github.com/MycroftAI/mycroft-precise/tree/dev/runner";
```
