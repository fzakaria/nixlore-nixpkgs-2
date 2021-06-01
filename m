From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pferd: init at 3.0.1
Date: Tue, 01 Jun 2021 12:39:43 +0000
Message-ID: <125210.rc643064119@nixpkgs.nixlore.dev>
In-Reply-To: <125210.patch.793616b5e65a@nixpkgs.nixlore.dev>
References: <125210@nixpkgs.nixlore.dev> <125210.patch.793616b5e65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125210#discussion_r643064119
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pferd/default.nix b/pkgs/tools/misc/pferd/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Garmelon";
> +    repo = "PFERD";
> +    rev = "v${version}";
> +    sha256 = "1s0z8yajy3n194pnlqb48hy2n5qvhkzwbpksrdyds79vfq0b9rdl";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  propagatedBuildInputs = with python3.pkgs; [
```
