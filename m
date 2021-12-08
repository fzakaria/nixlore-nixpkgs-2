From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] your-editor: 1206 -> 1303
Date: Wed, 08 Dec 2021 19:18:30 +0000
Message-ID: <149675.rc765176012@nixpkgs.nixlore.dev>
In-Reply-To: <149675.patch.c8f0e7f79f35@nixpkgs.nixlore.dev>
References: <149675@nixpkgs.nixlore.dev> <149675.patch.c8f0e7f79f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149675#discussion_r765176012
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
> @@ -21,8 +21,9 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Your-editor (yed) is a small and simple terminal editor core that is meant to be extended through a powerful plugin architecture";
>      homepage = "https://your-editor.org/";
> +    changelog = "https://github.com/your-editor/yed/blob/1303/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/your-editor/yed/blob/${version}/CHANGELOG.md";
```
