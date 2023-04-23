From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owncloud-client: 2.11.0.8354 -> 3.2.1
Date: Sun, 23 Apr 2023 20:30:14 +0000
Message-ID: <226181.rc1174639384@nixpkgs.nixlore.dev>
In-Reply-To: <226181.patch.b8e9168ca74d@nixpkgs.nixlore.dev>
References: <226181@nixpkgs.nixlore.dev> <226181.patch.b8e9168ca74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226181#discussion_r1174639384
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix b/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
> @@ -18,7 +18,7 @@ mkDerivation rec {
>    meta = with lib; {
>      description = "C++ Qt API for Libre Graph, a free API for cloud collaboration inspired by the MS Graph API";
>      homepage = "https://owncloud.org";
> -    maintainers = [ maintainers.qknight ];
> +    maintainers = [ maintainers.qknight maintainers.hellwolf ];

```suggestion
    maintainers = with maintainers; [ qknight hellwolf ];
```
