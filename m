From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xournalpp:_1.1.0_=E2=86=92_1.1.1?=
Date: Mon, 14 Feb 2022 14:26:56 +0000
Message-ID: <159902.rc805895461@nixpkgs.nixlore.dev>
In-Reply-To: <159902.patch.feb2385be597@nixpkgs.nixlore.dev>
References: <159902@nixpkgs.nixlore.dev> <159902.patch.feb2385be597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159902#discussion_r805895461
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xournalpp/default.nix b/pkgs/applications/graphics/xournalpp/default.nix
> @@ -55,6 +55,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Xournal++ is a handwriting Notetaking software with PDF annotation support";
>      homepage    = "https://xournalpp.github.io/";
> +    changelog   = "https://github.com/xournalpp/xournalpp/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog   = "https://github.com/xournalpp/xournalpp/blob/master/CHANGELOG.md";
```

this way the link is clickable
