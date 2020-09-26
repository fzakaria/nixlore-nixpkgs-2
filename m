From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-privacy: init at 2.0.0
Date: Sat, 26 Sep 2020 19:26:54 +0000
Message-ID: <98773.rc495487540@nixpkgs.nixlore.dev>
In-Reply-To: <98773.patch.ef6aa9c3db39@nixpkgs.nixlore.dev>
References: <98773@nixpkgs.nixlore.dev> <98773.patch.ef6aa9c3db39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98773#discussion_r495487540
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/git-privacy/default.nix b/pkgs/tools/misc/git-privacy/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    GitPython
> +    pynacl
> +  ];
> +
> +  meta = with lib; {
> +    description = "Redact Git author and committer dates to keep committing behaviour more private.";
> +    license = licenses.bsd2;
> +    homepage = "https://github.com/EMPRI-DEVOPS/git-privacy";

please add yourself as maintainer
