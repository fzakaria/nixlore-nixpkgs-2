From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ronin: init at 2.0.1
Date: Mon, 22 May 2023 04:23:23 +0000
Message-ID: <224580.rc1199940281@nixpkgs.nixlore.dev>
In-Reply-To: <224580@nixpkgs.nixlore.dev>
References: <224580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224580#discussion_r1199940281
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ronin/.bundle/config b/pkgs/tools/security/ronin/.bundle/config
> @@ -0,0 +1,2 @@
> +---
> +BUNDLE_FORCE_RUBY_PLATFORM: "true"

Please remove this file since it doesn't have any effect in the package.
