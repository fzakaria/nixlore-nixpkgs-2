From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: add tests
Date: Thu, 15 Jun 2023 15:31:48 +0000
Message-ID: <237933.rc1231199050@nixpkgs.nixlore.dev>
In-Reply-To: <237933.rc1231132569@nixpkgs.nixlore.dev>
References: <237933@nixpkgs.nixlore.dev> <237933.rc1231132569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237933#discussion_r1231199050
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qownnotes.nix b/nixos/tests/qownnotes.nix
> @@ -0,0 +1,72 @@
> +import ./make-test-python.nix ({ pkgs, ...} :
> +
> +{
> +  name = "qownnotes";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ pbek ];
> +    timeout = 1800;

Yes, it is. Thank you!
