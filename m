From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Fri, 20 Jan 2023 13:52:10 +0000
Message-ID: <208623.rc1082560959@nixpkgs.nixlore.dev>
In-Reply-To: <208623.patch.ea5910f66cdc@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.patch.ea5910f66cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1082560959
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -1,25 +1,72 @@
> [...]
>  
>    src = fetchurl {
>      name = "${pname}-src-${version}.tar.gz";
>      # see https://codeberg.org/forgejo/forgejo/releases
> -    url = "https://codeberg.org/attachments/976c426a-3e04-49ff-9762-47fab50624a3";
> -    hash = "sha256-kreBMHlMVB1UeG67zMbszGrgjaROateCRswH7GrKnEw=";
> +    url = "https://codeberg.org/attachments/c829784c-3b85-4996-9dc6-09e12e40a93a";
> +    hash = "sha256-42bR18T5ATVyhPejeHpOTkeP6VwYu5HFfei8oMjRJy8=";

```suggestion
    url = "https://codeberg.org/attachments/5d59ec04-9f29-4b32-a1ef-bec5c3132e26";
    hash = "sha256-RLShwdx8geyFr1Jk5qDVbsEt2hCjdrwX0lNHea7P+pk=";
```
for [v1.18.2-0](https://codeberg.org/forgejo/forgejo/releases/tag/v1.18.2-0)
