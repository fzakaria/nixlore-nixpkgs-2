From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt-retrieval-plugin: init at unstable-2023-03-28
Date: Thu, 30 Mar 2023 20:51:17 +0000
Message-ID: <223955.rc1153774527@nixpkgs.nixlore.dev>
In-Reply-To: <223955.rc1153757607@nixpkgs.nixlore.dev>
References: <223955@nixpkgs.nixlore.dev> <223955.rc1153757607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223955#discussion_r1153774527
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiktoken/default.nix b/pkgs/development/python-modules/tiktoken/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, libiconv
> +, requests
> +, regex
> +, blobfile
> +}:
> +let
> +  pname = "tiktoken";
> +  version = "0.2.0";

originally I wanted to keep the one that chatgpt-retrieval-plugin was using, but it's working with the most recent version as well so all good.
