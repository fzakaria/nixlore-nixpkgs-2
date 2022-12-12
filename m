From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vitess: init at 15.0.0
Date: Mon, 12 Dec 2022 13:18:30 +0000
Message-ID: <203905.rc1045817862@nixpkgs.nixlore.dev>
In-Reply-To: <203905.patch.84fb8f93783c@nixpkgs.nixlore.dev>
References: <203905@nixpkgs.nixlore.dev> <203905.patch.84fb8f93783c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203905#discussion_r1045817862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/vitess/default.nix b/pkgs/development/tools/database/vitess/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [ sqlite ];
> +
> +  subPackages = [ "go/cmd/..." ];
> +
> +  preCheck = "ln -s $GOPATH/bin .";
> +
> +  meta = with lib; {
> +    homepage = "http://vitess.io";

```suggestion
    homepage = "https://vitess.io/";
```
