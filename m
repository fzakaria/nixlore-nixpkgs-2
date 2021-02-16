From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sagemaker
Date: Tue, 16 Feb 2021 23:23:00 +0000
Message-ID: <113338.rc577208950@nixpkgs.nixlore.dev>
In-Reply-To: <113338.patch.818820a2f1b8@nixpkgs.nixlore.dev>
References: <113338@nixpkgs.nixlore.dev> <113338.patch.818820a2f1b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113338#discussion_r577208950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf3-to-dict/default.nix b/pkgs/development/python-modules/protobuf3-to-dict/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ protobuf six ];
> +
> +  meta = with lib; {
> +    description =
> +      "A teeny Python library for creating Python dicts from protocol buffers and the reverse";

```suggestion
    description = "A teeny Python library for creating Python dicts from protocol buffers and the reverse";
```
