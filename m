From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.complycube: init at 1.1.6
Date: Sun, 29 Oct 2023 06:22:57 +0000
Message-ID: <236895.rc1375376409@nixpkgs.nixlore.dev>
In-Reply-To: <236895.patch.83c57504dc40@nixpkgs.nixlore.dev>
References: <236895@nixpkgs.nixlore.dev> <236895.patch.83c57504dc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236895#discussion_r1375376409
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/complycube/default.nix b/pkgs/development/python-modules/complycube/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  src = fetchPypi rec {
> +    inherit version;
> +    pname = "complycube";
> +    hash = "sha256-hetcn5RX582CRVmtG5dAvr+NXD+7NKJjaqgOo8LlpqM=";
> +  };
> +
> +  nativeCheckInputs = [

```suggestion
  nativeBuildInputs = [
```
Besides this, LGTM
