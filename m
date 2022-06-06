From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Mon, 06 Jun 2022 01:48:07 +0000
Message-ID: <176464.rc889772454@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc889738902@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc889738902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r889772454
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/prelink/default.nix b/pkgs/development/tools/misc/prelink/default.nix
> @@ -1,20 +1,37 @@
> [...]
> +  preCheck = ''
> +    patchShebangs --build testsuite
> +  '';
>  
>    meta = {
> -    homepage = "https://people.redhat.com/jakub/prelink/";
> +    homepage = "https://wiki.yoctoproject.org/wiki/Cross-Prelink";
> +    #homepage = "https://people.redhat.com/jakub/prelink/";

for now i just copied the prelink from ericson's pr. i'll clean it up later
