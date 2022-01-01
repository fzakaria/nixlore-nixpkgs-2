From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sigi: init at 2.1.1
Date: Sat, 01 Jan 2022 14:13:53 +0000
Message-ID: <153056.rc777112334@nixpkgs.nixlore.dev>
In-Reply-To: <153056.patch.bea08efd6853@nixpkgs.nixlore.dev>
References: <153056@nixpkgs.nixlore.dev> <153056.patch.bea08efd6853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153056#discussion_r777112334
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sigi/default.nix b/pkgs/applications/misc/sigi/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  passthru.tests.version = testVersion { package = sigi; };
> +
> +  meta = with lib; {
> +    description = "CLI tool for organization and planning";
> +    homepage = "https://github.com/hiljusti/${pname}";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ hiljusti ];
> +    mainProgram = "sigi";

This is default.
