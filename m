From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [REVIEW] codefresh: init at 0.74.8
Date: Mon, 18 Jan 2021 00:13:19 +0000
Message-ID: <105183.rc559261479@nixpkgs.nixlore.dev>
In-Reply-To: <105183.r570111381@nixpkgs.nixlore.dev>
References: <105183@nixpkgs.nixlore.dev> <105183.r570111381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105183#discussion_r559261479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/codefresh/default.nix b/pkgs/tools/admin/codefresh/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "codefresh-io";
> +    repo = "cli";
> +    rev = "v${version}";
> +    sha256 = "0rbrcplpc3ay951zj39738h6ny83h35a395k3li1mdji5kxvxmqz";
> +  };
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
