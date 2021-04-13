From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: init at 0.1.1
Date: Tue, 13 Apr 2021 11:24:20 +0000
Message-ID: <119285.rc612358362@nixpkgs.nixlore.dev>
In-Reply-To: <119285.patch.a71b18f5d48e@nixpkgs.nixlore.dev>
References: <119285@nixpkgs.nixlore.dev> <119285.patch.a71b18f5d48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119285#discussion_r612358362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "mautrix-signal";
> +  version = "v0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "tulir";
> +    repo = "mautrix-signal";
> +    rev = "39f5d39e8cb16538cf91304c2782eec0d0df38a6";

```suggestion
    rev = "v${version}";
```
