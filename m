From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 3.15 -> 3.17.1
Date: Fri, 05 Aug 2022 05:19:00 +0000
Message-ID: <185177.rc938449812@nixpkgs.nixlore.dev>
In-Reply-To: <185177@nixpkgs.nixlore.dev>
References: <185177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185177#discussion_r938449812
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crun/default.nix b/pkgs/applications/virtualization/crun/default.nix
> @@ -11,6 +11,7 @@
>  , yajl
>  , nixosTests
>  , criu
> +, protobufc

Please move the crun changes to a separate commit.
