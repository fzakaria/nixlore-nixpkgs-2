From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Sat, 22 May 2021 01:53:17 +0000
Message-ID: <123426.rc637337909@nixpkgs.nixlore.dev>
In-Reply-To: <123426.patch.14bf8f109be9@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.patch.14bf8f109be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r637337909
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/brscan5.nix b/nixos/tests/brscan5.nix
> @@ -0,0 +1,34 @@
> +# integration tests for brscan5 sane driver
> +#
> +
> +import ./make-test-python.nix ({ pkgs, ...} : {

Really nice that the module has a test. Great job.
