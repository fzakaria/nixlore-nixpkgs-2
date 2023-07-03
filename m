From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharp-ls: init at 0.8.0
Date: Mon, 03 Jul 2023 08:17:38 +0000
Message-ID: <241185.rc1250462138@nixpkgs.nixlore.dev>
In-Reply-To: <241185.patch.2040b2c382f6@nixpkgs.nixlore.dev>
References: <241185@nixpkgs.nixlore.dev> <241185.patch.2040b2c382f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241185#discussion_r1250462138
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/csharp-ls/default.nix b/pkgs/development/tools/language-servers/csharp-ls/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  dotnet-sdk = sdk_7_0;
> +  dotnet-runtime = sdk_7_0;
> +
> +  meta = with lib; {
> +    description = "Roslyn-based LSP language server for C#";
> +    homepage = "https://github.com/razzmatazz/csharp-language-server";
> +    changelog = "https://github.com/razzmatazz/csharp-language-server/releases/tag/v${version}";

Does `version` here mean `lib.version`?
