From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: init at unstable
Date: Mon, 06 Mar 2023 00:36:07 +0000
Message-ID: <215439.rc1125767203@nixpkgs.nixlore.dev>
In-Reply-To: <215439.patch.0de0ab5f9d88@nixpkgs.nixlore.dev>
References: <215439@nixpkgs.nixlore.dev> <215439.patch.0de0ab5f9d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215439#discussion_r1125767203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix b/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  vendorSha256 = "0a3q7rsk37dc6v3vnqaywkimaqvyjmkrwljhcjcnswsdfcgng62b";
> +
> +  meta = with lib; {
> +    mainProgram = "act_runner";
> +    maintainers = with maintainers; [ techknowlogick ];
> +    license = licenses.mit;
> +    homepage = "https://gitea.com/gitea/act_runner";
> +    description = "A runner for Gitea based on act";

Usually we would sort this almost exact opposite
