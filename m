From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Mon, 11 Sep 2023 20:48:05 +0000
Message-ID: <215137.rc1322058247@nixpkgs.nixlore.dev>
In-Reply-To: <215137.rc1321925786@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev> <215137.rc1321925786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#discussion_r1322058247
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/der-ascii/default.nix b/pkgs/tools/security/der-ascii/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with lib; {
> +    description = ''
> +      A small human-editable language to emit DER or BER encodings of ASN.1
> +      structures and malformed variants of them
> +    '';
> +    homepage = "https://github.com/google/der-ascii";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ alexshpilkin ];

I’ll just plop both of you into the list then, if you don’t mind :) My use of this tool was honestly quite situational and I don’t expect to be keeping careful track of it, I just had the packaging written up anyway and thought I might as well submit it.
