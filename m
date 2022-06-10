From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyjnius: init at 1.4.0
Date: Fri, 10 Jun 2022 20:06:32 +0000
Message-ID: <177170.rc894855273@nixpkgs.nixlore.dev>
In-Reply-To: <177170.patch.dbd69e7feda4@nixpkgs.nixlore.dev>
References: <177170@nixpkgs.nixlore.dev> <177170.patch.dbd69e7feda4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177170#discussion_r894855273
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjnius/default.nix b/pkgs/development/python-modules/pyjnius/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "1.4.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "8bc1a1b06fb11df8dd8b8d56f5ecceab614d4ba70cf559c64ae2f146423d53ce";
> +  };
> +  propagatedBuildInputs = [
> +  six

```suggestion
    six
```
