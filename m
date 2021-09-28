From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Tue, 28 Sep 2021 13:19:37 +0000
Message-ID: <139514.rc717568445@nixpkgs.nixlore.dev>
In-Reply-To: <139514.patch.5aa50bfbb4e4@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev> <139514.patch.5aa50bfbb4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#discussion_r717568445
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -409,15 +410,14 @@ findInputs() {
>      # The current package's host and target offset together
>      # provide a <=-preserving homomorphism from the relative
>      # offsets to current offset
> -    local -i mapOffsetResult
>      function mapOffset() {
>          local -r inputOffset="$1"
> +        local -n outputOffset="$2"

Why did this change fro -r to -n?
