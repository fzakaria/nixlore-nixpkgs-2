From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: init at 0.60
Date: Fri, 01 Oct 2021 02:20:32 +0000
Message-ID: <139453.rc719892762@nixpkgs.nixlore.dev>
In-Reply-To: <139453.patch.4acc1749db2c@nixpkgs.nixlore.dev>
References: <139453@nixpkgs.nixlore.dev> <139453.patch.4acc1749db2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139453#discussion_r719892762
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    longDescription = ''
> +      Game of Trees (Got) is a version control system which prioritizes
> +      ease of use and simplicity over flexibility.
> +
> +      Got uses Git repositories to store versioned data. Git can be used
> +      for any functionality which has not yet been implemented in
> +      Got. It will always remain possible to work with both Got and Git
> +      on the same repository.'';

```suggestion
      on the same repository.
    '';
```
