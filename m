From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Tue, 04 May 2021 22:07:00 +0000
Message-ID: <121706.rc626141889@nixpkgs.nixlore.dev>
In-Reply-To: <121706.patch.5f42984b67ab@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev> <121706.patch.5f42984b67ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#discussion_r626141889
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kratos/default.nix b/pkgs/applications/misc/kratos/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  meta = with lib; {
> +    maintainer = with maintainers; [ mrmebelman ];
> +    homepage = "https://www.ory.sh/kratos/";
> +    license = licenses.asl20;
> +    description = "ORY Kratos is an API-first Identity and User Management system that is built according to cloud architecture best practices.";

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does. https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes
