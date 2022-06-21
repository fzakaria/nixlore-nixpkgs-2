From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf-tester: init at 0.6.10
Date: Tue, 21 Jun 2022 01:33:39 +0000
Message-ID: <178277.rc902087444@nixpkgs.nixlore.dev>
In-Reply-To: <178277.patch.7b564cd76f86@nixpkgs.nixlore.dev>
References: <178277@nixpkgs.nixlore.dev> <178277.patch.7b564cd76f86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178277#discussion_r902087444
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/waf-tester/default.nix b/pkgs/tools/security/waf-tester/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    command = "waf-tester -version";
> +    version = "waf-tester ${version}, commit none, built at unknown by unknown";
> +  };
> +
> +  meta = with lib; {
> +    description = "Tool to test Web Application Firewalls (WAFs)";
> +    homepage = "https://github.com/jreisinger/waf-tester";
> +    # https://github.com/jreisinger/waf-tester/issues/2

Wasn't it solved?
