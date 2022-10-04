From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maigret: 0.4.3 -> 0.4.4
Date: Tue, 04 Oct 2022 13:55:55 +0000
Message-ID: <194216.rc986900504@nixpkgs.nixlore.dev>
In-Reply-To: <194216.patch.11075c265858@nixpkgs.nixlore.dev>
References: <194216@nixpkgs.nixlore.dev> <194216.patch.11075c265858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194216#discussion_r986900504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/maigret/default.nix b/pkgs/tools/security/maigret/default.nix
> @@ -82,6 +79,8 @@ python3.pkgs.buildPythonApplication rec {
>      "test_pdf_report"
>      "test_self_check_db_negative_enabled"
>      "test_self_check_db_positive_enable"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "test_asyncio_progressbar_executor"

Please add a short comment here why the test is disabled
