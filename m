From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: 3.3.5 -> 3.3.8
Date: Fri, 10 Feb 2023 15:23:33 +0000
Message-ID: <212926.rc1102894091@nixpkgs.nixlore.dev>
In-Reply-To: <212926.patch.48c2d3284a16@nixpkgs.nixlore.dev>
References: <212926@nixpkgs.nixlore.dev> <212926.patch.48c2d3284a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212926#discussion_r1102894091
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
> @@ -1,16 +1,22 @@
> [...]
> -  version = "3.3.5";
> +  version = "3.3.8";
>    disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "12mgxs1ndhdjjkydx48b95na9k9h0disfqgrr6wxx7vda6dqvcwz";
> +    sha256 = "sha256-g6wH7lXqK0yJ8AxO1HFxMvBicBJ9NGWlPePFyxl9Qc4=";

```suggestion
    hash = "sha256-g6wH7lXqK0yJ8AxO1HFxMvBicBJ9NGWlPePFyxl9Qc4=";
```
