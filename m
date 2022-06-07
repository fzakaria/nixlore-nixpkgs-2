From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: fix missing pyserial dependency
Date: Tue, 07 Jun 2022 12:32:21 +0000
Message-ID: <176604.rc891162449@nixpkgs.nixlore.dev>
In-Reply-To: <176604.rc890885945@nixpkgs.nixlore.dev>
References: <176604@nixpkgs.nixlore.dev> <176604.rc890885945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176604#discussion_r891162449
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -116,6 +117,15 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    "jinja2"
> +    "jsonpatch"
> +    "jsonschema"
> +    "netifaces"
> +    "oauthlib"
> +    "yaml"
> +    "requests"
> +    "serial"

Understood, thank you for the feedback. I used the `pythonImportsCheck` to confirm that the `serial` dependency was missing.
