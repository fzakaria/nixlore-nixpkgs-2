From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.4.1 -> 3.6.0
Date: Sun, 25 Oct 2020 17:11:17 +0000
Message-ID: <101628.rc511623518@nixpkgs.nixlore.dev>
In-Reply-To: <101628.patch.680df517d75c@nixpkgs.nixlore.dev>
References: <101628@nixpkgs.nixlore.dev> <101628.patch.680df517d75c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101628#discussion_r511623518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -12,17 +12,31 @@ let
> [...]
> +  cloudAgent = buildGoModule {
> +    pname = "cloud-agent";
> +    version = "0.1.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "cdr";
> +      repo = "cloud-agent";
> +      rev = "0.1.0";

```suggestion
      rev = version;
```
