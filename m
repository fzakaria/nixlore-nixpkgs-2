From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] scalingo: init at 1.29.1
Date: Fri, 02 Jun 2023 20:19:02 +0000
Message-ID: <224858.rc1214798629@nixpkgs.nixlore.dev>
In-Reply-To: <224858.rc1214377841@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev> <224858.rc1214377841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858#discussion_r1214798629
X-GitHub-Login: cimm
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

I removed the tag. Thanks for the feedback!
