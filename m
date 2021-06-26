From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync to 1.0.3
Date: Sat, 26 Jun 2021 16:06:39 +0000
Message-ID: <128203.rc659184945@nixpkgs.nixlore.dev>
In-Reply-To: <128203.patch.fe090d4c1348@nixpkgs.nixlore.dev>
References: <128203@nixpkgs.nixlore.dev> <128203.patch.fe090d4c1348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128203#discussion_r659184945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -1,23 +1,28 @@
> [...]
> -    # ledger-autosync specifies an URL for its ofxparse
> -    # dependency. This patch removes the URL to only use the
> -    # `ofxparse` name. This works because nixpkgs' version of ofxparse
> -    # is more recent than the latest release.
> -    ./fix-ofxparse-dependency.patch
> +  nativeBuildInputs = with python3Packages; [
> +    poetry-core
> +    pytest

```suggestion
```
