From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sat, 23 Jan 2021 19:21:30 +0000
Message-ID: <110620.rc563189147@nixpkgs.nixlore.dev>
In-Reply-To: <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev> <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563189147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xlsx2html/default.nix b/pkgs/development/python-modules/xlsx2html/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.2.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1qd63la7jdrnshshbs7vfy9bsksxz96qgqf8pqkvycrz8qlh36ai";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  propagatedBuildInputs = [
```
