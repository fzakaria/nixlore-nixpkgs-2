From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-mail: init at unstable-2021-06-21
Date: Tue, 22 Jun 2021 00:11:28 +0000
Message-ID: <127696.rc655786372@nixpkgs.nixlore.dev>
In-Reply-To: <127696.patch.246ae1de110e@nixpkgs.nixlore.dev>
References: <127696@nixpkgs.nixlore.dev> <127696.patch.246ae1de110e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127696#discussion_r655786372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/elementary-mail/default.nix b/pkgs/desktops/pantheon/apps/elementary-mail/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  pname = "elementary-mail";
> +  version = "unstable-2021-06-21";
> +
> +  repoName = "mail";
> +
> +  src = fetchFromGitHub {
> +    owner = "elementary";
> +    repo = repoName;

```suggestion
  src = fetchFromGitHub {
    owner = "elementary";
    repo = "mail";
```
