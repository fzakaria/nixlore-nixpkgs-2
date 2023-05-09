From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: init at 2.0.785
Date: Tue, 09 May 2023 21:03:20 +0000
Message-ID: <192829.rc1189129448@nixpkgs.nixlore.dev>
In-Reply-To: <192829.patch.366fc5fc4ea7@nixpkgs.nixlore.dev>
References: <192829@nixpkgs.nixlore.dev> <192829.patch.366fc5fc4ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192829#discussion_r1189129448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/git-credential-manager/default.nix b/pkgs/development/tools/misc/git-credential-manager/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/GitCredentialManager/git-credential-manager";
> +    description = "Secure, cross-platform Git credential storage with authentication to GitHub, Azure Repos, and other popular Git hosting services";
> +    longDescription = ''
> +      Git Credential Manager (GCM) is a secure Git credential helper built on .NET that runs on Windows, macOS, and Linux.
> +
> +      Compared to Git's built-in credential helpers (Windows: wincred, macOS: osxkeychain, Linux: gnome-keyring/libsecret) which provides single-factor authentication support working on any HTTP-enabled Git repository, GCM provides multi-factor authentication support for Azure DevOps, Azure DevOps Server (formerly Team Foundation Server), GitHub, Bitbucket, and GitLab.

```suggestion
      Compared to Git's built-in credential helpers (Windows: wincred, macOS: osxkeychain, Linux: gnome-keyring/libsecret)
      which provides single-factor authentication support working on any HTTP-enabled Git repository,
      GCM provides multi-factor authentication support for Azure DevOps, Azure DevOps Server, GitHub, Bitbucket, and GitLab.
```
