From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] forgejo: init at 1.18.0-rc1-1
Date: Sat, 17 Dec 2022 19:12:49 +0000
Message-ID: <206493.rc1051444701@nixpkgs.nixlore.dev>
In-Reply-To: <206493.rc1051357346@nixpkgs.nixlore.dev>
References: <206493@nixpkgs.nixlore.dev> <206493.rc1051357346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206493#discussion_r1051444701
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  passthru.tests = nixosTests.gitea;
> +
> +  meta = with lib; {
> +    description = "Beyond coding. We forge.";
> +    homepage = "https://forgejo.org";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ disassembler kolaente ma27 techknowlogick ];

Ah, whoops, I changed the maintainers on the module but forgot to on the package.
Fixed. If you do want to be added as maintainers, let me know.
