From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.1.0 -> 4.5.0
Date: Tue, 21 Mar 2023 22:09:25 +0000
Message-ID: <222359.rc1144038424@nixpkgs.nixlore.dev>
In-Reply-To: <222359.patch.695a3c582ed8@nixpkgs.nixlore.dev>
References: <222359@nixpkgs.nixlore.dev> <222359.patch.695a3c582ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222359#discussion_r1144038424
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/aws-workspaces/default.nix b/pkgs/applications/networking/remote/aws-workspaces/default.nix
> @@ -70,6 +74,6 @@ stdenv.mkDerivation rec {
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.unfree;
>      platforms = [ "x86_64-linux" ]; # TODO Mac support
> -    maintainers = [ maintainers.mausch ];
> +    maintainers = with maintainers; [ mausch dylanmtaylor ]

```suggestion
    maintainers = with maintainers; [ mausch dylanmtaylor ];
```

I missed that semicolon before :man_facepalming:
