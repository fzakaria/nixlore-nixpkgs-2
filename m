From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.email-reply-parser: init at 0.5.12
Date: Sun, 01 Dec 2024 07:51:17 +0000
Message-ID: <244735.rc1864771827@nixpkgs.nixlore.dev>
In-Reply-To: <244735.patch.e75a67398c27@nixpkgs.nixlore.dev>
References: <244735@nixpkgs.nixlore.dev> <244735.patch.e75a67398c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244735#discussion_r1864771827
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/email-reply-parser/default.nix b/pkgs/development/python-modules/email-reply-parser/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "zapier";
> +    repo = "email-reply-parser";
> +    rev = "v${version}";
> +    hash = "sha256-UFyqYVvZMQ46Ph9h6Z21t1sDS4QTmjeJMFZjBiWOJNs=";
> +  };
> +
> +  pythonImportsCheck = [ "email_reply_parser" ];
> +

Please enable checks.
