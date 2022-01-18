From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gay: init at 1.2.8
Date: Tue, 18 Jan 2022 23:53:45 +0000
Message-ID: <155541.rc787242267@nixpkgs.nixlore.dev>
In-Reply-To: <155541.rc787222411@nixpkgs.nixlore.dev>
References: <155541@nixpkgs.nixlore.dev> <155541.rc787222411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155541#discussion_r787242267
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +python39Packages.buildPythonPackage rec {
> +  name = "gay";
> +  version = "1.2.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "ms-jpq";
> +    repo = "gay";
> +    rev = "1e3e96815c68214533a925c86a52b0acf832a359";

Can you add that explanation as a comment? In the meantime I’ve opened an issue: https://github.com/ms-jpq/gay/issues/12
