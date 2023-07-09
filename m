From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotool: init at 1.3
Date: Sun, 09 Jul 2023 11:00:01 +0000
Message-ID: <230342.rc1257460325@nixpkgs.nixlore.dev>
In-Reply-To: <230342.patch.eca89b077f22@nixpkgs.nixlore.dev>
References: <230342@nixpkgs.nixlore.dev> <230342.patch.eca89b077f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230342#discussion_r1257460325
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/dotool/default.nix b/pkgs/tools/dotool/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "dotool";
> +    rev = version;
> +    hash = "sha256-z0fQ+qenHjtoriYSD2sOjEvfLVtZcMJbvnjKZFRSsMA=";
> +  };
> +
> +  vendorHash = "sha256-v0uoG9mNaemzhQAiG85RequGjkSllPd4UK2SrLjfm7A=";
> +
> +  patches = [ ./fix-paths.patch ];

Would it be possible to add a comment for the patch ?

See https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-patch-comment.md
