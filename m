From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Mon, 08 Nov 2021 00:21:02 +0000
Message-ID: <142825.rc744340906@nixpkgs.nixlore.dev>
In-Reply-To: <142825.rc739225750@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.rc739225750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r744340906
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dhall.section.md b/doc/languages-frameworks/dhall.section.md
> @@ -342,6 +342,37 @@ $ dhall-to-nixpkgs directory ~/proj/dhall-semver
> [...]
> +    file = "package.dhall";
> +    source = false;
> +    document = false;
> +    dependencies = [
> +      (buildDhallUrl {
> +        url = "https://prelude.dhall-lang.org/v17.0.0/package.dhall";
> +        hash = "sha256-ENs8kZwl6QRoM9+Jeo/+JwHcOQ+giT2VjDQwUkvlpD4=";
> +        dhall-hash = "sha256:10db3c919c25e9046833df897a8ffe2701dc390fa0893d958c3430524be5a43e";

I personally prefer `dhallHash` as my understanding is that the Nixpkgs convention is to use camel case and not kebob-case for identifiers
