From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmailctl: add comment why unstable is tracked
Date: Sun, 27 Mar 2022 17:38:27 +0000
Message-ID: <165976.rc835939509@nixpkgs.nixlore.dev>
In-Reply-To: <165976.patch.4a1b37d60106@nixpkgs.nixlore.dev>
References: <165976@nixpkgs.nixlore.dev> <165976.patch.4a1b37d60106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165976#discussion_r835939509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gmailctl/default.nix b/pkgs/applications/networking/gmailctl/default.nix
> @@ -6,6 +6,8 @@
>  
>  buildGoModule rec {
>    pname = "gmailctl";
> +  # on an unstable version because of https://github.com/mbrt/gmailctl/issues/232

```suggestion
  # on an unstable version because of https://github.com/mbrt/gmailctl/issues/232
```
