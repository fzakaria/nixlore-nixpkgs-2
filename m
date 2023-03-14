From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payload-dumper-go: init at 1.2.2
Date: Tue, 14 Mar 2023 07:25:31 +0000
Message-ID: <221064.rc1135094878@nixpkgs.nixlore.dev>
In-Reply-To: <221064.patch.ceea8b450795@nixpkgs.nixlore.dev>
References: <221064@nixpkgs.nixlore.dev> <221064.patch.ceea8b450795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221064#discussion_r1135094878
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/payload-dumper-go/default.nix b/pkgs/tools/archivers/payload-dumper-go/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An android OTA payload dumper written in Go";
> +    homepage = "https://github.com/ssut/payload-dumper-go";
> +    changelog = "https://github.com/ssut/payload-dumper-go/releases/tag/${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ aleksana ];
> +    mainProgram = "payload-dumper-go";

`mainProgram` is redundant.
