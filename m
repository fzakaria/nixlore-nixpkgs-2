From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hushboard: init at 2021-03-17
Date: Wed, 06 Oct 2021 03:54:32 +0000
Message-ID: <140682.rc722865433@nixpkgs.nixlore.dev>
In-Reply-To: <140682.patch.0b4c16d22904@nixpkgs.nixlore.dev>
References: <140682@nixpkgs.nixlore.dev> <140682.patch.0b4c16d22904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140682#discussion_r722865433
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hushboard/default.nix b/pkgs/applications/audio/hushboard/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, pygobject3
> +, six
> +, xlib
> +}:
> +
> +buildPythonApplication {
> +  pname = "hushboard";
> +  version = "unstable-2021-03-17";

```suggestion
  version = "0.pre+unstable=2021-03-17";
```

(Shameless plug to future https://github.com/NixOS/rfcs/pull/107; feel free to accept or reject it)
