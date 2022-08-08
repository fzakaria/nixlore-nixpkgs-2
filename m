From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hysteria: init at 1.1.0
Date: Mon, 08 Aug 2022 20:59:32 +0000
Message-ID: <184591.rc940659181@nixpkgs.nixlore.dev>
In-Reply-To: <184591.rc940636709@nixpkgs.nixlore.dev>
References: <184591@nixpkgs.nixlore.dev> <184591.rc940636709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184591#discussion_r940659181
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "hysteria";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "HyNetwork";
> +    repo = "${pname}";

Yeah, that looks good to me,
