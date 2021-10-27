From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: init at 1.5.1
Date: Wed, 27 Oct 2021 21:09:01 +0000
Message-ID: <143160.rc737848545@nixpkgs.nixlore.dev>
In-Reply-To: <143160.rc737837174@nixpkgs.nixlore.dev>
References: <143160@nixpkgs.nixlore.dev> <143160.rc737837174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143160#discussion_r737848545
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Create and manage multiple choice questionnaires with automated marking.";
> +    longDescription = ''
> +            Create, manage and mark multiple-choice questionnaires.
> +            auto-multiple-choice features automated or manual formatting with
> +            LaTeX, shuffling of questions and answers and automated marking using
> +            Optical Mark Recognition.

Fixed in a different commit, by running nixpkgs-fmt.
