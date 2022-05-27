From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectre-cli: init at unstable-2022-02-05
Date: Fri, 27 May 2022 08:31:32 +0000
Message-ID: <174811.rc883394125@nixpkgs.nixlore.dev>
In-Reply-To: <174811.patch.74e4125f1805@nixpkgs.nixlore.dev>
References: <174811@nixpkgs.nixlore.dev> <174811.patch.74e4125f1805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174811#discussion_r883394125
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/spectre-cli/default.nix b/pkgs/tools/security/spectre-cli/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "spectre.app";
> +    repo = "cli";
> +    rev = "a5e7aab28f44b90e5bd1204126339a81f64942d2";
> +    sha256 = "1kda4jj7sh940fpy9cqfgzmwjlwnkr75lqgm3addpzpblnw6vvwr";
> +    fetchSubmodules = true;
> +    deepClone = true;
> +    leaveDotGit = true;

```suggestion
    sha256 = "1hp4l1rhg7bzgx0hcai08rvcy6l9645sfngy2cr96l1bpypcld5i";
    fetchSubmodules = true;
```
Is there a particular reason the build needs the `.git` directory?
