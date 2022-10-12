From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.gateway: init at 223.6160.27
Date: Wed, 12 Oct 2022 16:19:37 +0000
Message-ID: <195132.rc993669168@nixpkgs.nixlore.dev>
In-Reply-To: <195132.patch.ca7c98346268@nixpkgs.nixlore.dev>
References: <195132@nixpkgs.nixlore.dev> <195132.patch.ca7c98346268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195132#discussion_r993669168
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
> @@ -18,6 +18,15 @@
> [...]
>      },
> +    "gateway": {
> +      "update-channel": "Gateway EAP",
> +      "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
> +      "version": "2022.3",
> +      "sha256": "031a9dbef0929b2fac01decf803f385b040a623a5c7bb70f066aec7fa4afa768",
> +      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-223.6160.27.tar.gz",
> +      "version-major-minor": "2022.3",

Gateway has been updated since this PR was created, rebase this PR to current master and run update.py again
