From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: init at 0.1.1
Date: Wed, 14 Apr 2021 17:28:23 +0000
Message-ID: <119285.rc613440485@nixpkgs.nixlore.dev>
In-Reply-To: <119285.patch.a71b18f5d48e@nixpkgs.nixlore.dev>
References: <119285@nixpkgs.nixlore.dev> <119285.patch.a71b18f5d48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119285#discussion_r613440485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tulir";
> +    repo = "mautrix-signal";
> +    rev = "v${version}";
> +    sha256 = "11snsl7i407855h39g1fgk26hinnq0inr8sjrgd319li0d3jwzxl";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  propagatedBuildInputs = with python3.pkgs; [
```
