From: "josephpage" <josephpage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] scalingo: init at 1.29.1
Date: Fri, 02 Jun 2023 13:30:16 +0000
Message-ID: <224858.rc1214377841@nixpkgs.nixlore.dev>
In-Reply-To: <224858.patch.cc298ebf7dfc@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev> <224858.patch.cc298ebf7dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858#discussion_r1214377841
X-GitHub-Login: josephpage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scalingo/default.nix b/pkgs/development/tools/scalingo/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  preConfigure = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  meta = with lib; {
> +    description = "Command Line client for Scalingo PaaS";
> +    homepage = "https://doc.scalingo.com/platform/cli/start";
> +    changelog = "https://github.com/Scalingo/cli/blob/master/CHANGELOG.md#1282";

I don't think you should point to a particular line, you should remove the `#1282` tag at the end of the url.
