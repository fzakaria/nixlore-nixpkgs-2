From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubemq: init kubemq-community at 2.2.12 and kubemqctl at 3.5.1
Date: Fri, 11 Mar 2022 10:02:40 +0000
Message-ID: <163657.rc824564011@nixpkgs.nixlore.dev>
In-Reply-To: <163657.patch.cfa288b486ba@nixpkgs.nixlore.dev>
References: <163657@nixpkgs.nixlore.dev> <163657.patch.cfa288b486ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163657#discussion_r824564011
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kubemq-community/default.nix b/pkgs/servers/kubemq-community/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoModule rec {
> +  pname = "kubemq-community";
> +  version = "2.2.12";
> +  src = fetchFromGitHub {
> +    owner = "kubemq-io";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256:06n3avcqknqzf9y03xqcsg36pwcha29j2psp9xsnir7hrx66zww8";

```suggestion
    sha256 = "06n3avcqknqzf9y03xqcsg36pwcha29j2psp9xsnir7hrx66zww8";
```
