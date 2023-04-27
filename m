From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinc-auditor: init at 5.21.29
Date: Thu, 27 Apr 2023 02:23:58 +0000
Message-ID: <226893.rc1178560964@nixpkgs.nixlore.dev>
In-Reply-To: <226893.rc1178233699@nixpkgs.nixlore.dev>
References: <226893@nixpkgs.nixlore.dev> <226893.rc1178233699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226893#discussion_r1178560964
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cinc-auditor/default.nix b/pkgs/tools/misc/cinc-auditor/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  inherit ruby;
> +
> +  exes = ["cinc-auditor"];
> +
> +  passthru.updateScript = bundlerUpdateScript "cinc-auditor-bin";
> +
> +  meta = with lib; {
> +    description = "Cinc Auditor is the community build of Inspec by Chef. Inspec is an open-source testing framework for infrastructure with a human- and machine-readable language for specifying compliance, security and policy requirements";

I will change the description.
