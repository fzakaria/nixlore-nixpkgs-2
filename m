From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Mon, 11 Sep 2023 21:18:49 +0000
Message-ID: <215137.rc1322084616@nixpkgs.nixlore.dev>
In-Reply-To: <215137.rc1321925786@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev> <215137.rc1321925786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#discussion_r1322084616
X-GitHub-Login: cpu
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

> I’ll just plop both of you into the list then, if you don’t mind :) My use of this tool was honestly quite situational and I don’t expect to be keeping careful track of it

I definitely don't mind and keep a pretty close watch on the upstream. I use this tool a lot and expect to build more things on top of it in the near future.

> ... Incidentally, any chance I could interest either of you in my dumpasn1 PR https://github.com/NixOS/nixpkgs/pull/215128? :)

I'm less keen on this one It looks like it's from another era of software development practices and I don't have any immediate use for it myself. Sorry :sweat_smile:
