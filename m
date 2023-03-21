From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.1.0 -> 4.5.0
Date: Tue, 21 Mar 2023 22:17:06 +0000
Message-ID: <222359.rc1144043394@nixpkgs.nixlore.dev>
In-Reply-To: <222359.rc1143699267@nixpkgs.nixlore.dev>
References: <222359@nixpkgs.nixlore.dev> <222359.rc1143699267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222359#discussion_r1144043394
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/aws-workspaces/default.nix b/pkgs/applications/networking/remote/aws-workspaces/default.nix
> @@ -5,15 +5,15 @@
> [...]
>    src = fetchurl {
> -    # ref https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/bionic/main/binary-amd64/Packages
> +    # ref https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/focal/main/binary-amd64/Packages
>      urls = [
> -      "https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/bionic/main/binary-amd64/workspacesclient_${version}_amd64.deb"
> -      "https://web.archive.org/web/20220709124028/https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/bionic/main/binary-amd64/workspacesclient_${version}_amd64.deb"
> +      "https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/focal/main/binary-amd64/workspacesclient_${version}_amd64.deb"
> +      "https://web.archive.org/web/20220709124028/https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/focal/main/binary-amd64/workspacesclient_${version}_amd64.deb"

Unfortunately it has to be uploaded manually. I just did that (I don't know why the URL is different now :man_shrugging: )

```suggestion
      "https://archive.org/download/workspacesclient_4.5.0.2006_amd64/workspacesclient_4.5.0.2006_amd64.deb"
```
