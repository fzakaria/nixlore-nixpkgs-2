From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace: fix URL and hash
Date: Thu, 03 Jun 2021 15:51:44 +0000
Message-ID: <125431.rc644914700@nixpkgs.nixlore.dev>
In-Reply-To: <125431.patch.908569cf06be@nixpkgs.nixlore.dev>
References: <125431@nixpkgs.nixlore.dev> <125431.patch.908569cf06be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125431#discussion_r644914700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/replace/default.nix b/pkgs/tools/text/replace/default.nix
> @@ -4,8 +4,8 @@ stdenv.mkDerivation {
>    name = "replace-2.24";

```suggestion
  pname = "replace";
  version = "2.24";
```

and add a rec one line above.
