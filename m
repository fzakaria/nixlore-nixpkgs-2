From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kube-linter: init at 0.2.5
Date: Tue, 04 Jan 2022 11:31:31 +0000
Message-ID: <149873.rc778012135@nixpkgs.nixlore.dev>
In-Reply-To: <149873.patch.97940712eb35@nixpkgs.nixlore.dev>
References: <149873@nixpkgs.nixlore.dev> <149873.patch.97940712eb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149873#discussion_r778012135
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6427,6 +6427,10 @@
>      githubId = 278013;
>      name = "Tomasz Kontusz";
>    };
> +  kube-linter = {
> +    name = "kube-linter Maintainers";
> +    email = "rhacs-kube-linter-eng@redhat.com";

This will mean that you won't get github notifications from our bot.

I really doubt that anyone would ever bother sending an email.
