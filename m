From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Sun, 30 Apr 2023 01:46:53 +0000
Message-ID: <228002.rc1181150597@nixpkgs.nixlore.dev>
In-Reply-To: <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181150597
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -341,6 +341,7 @@ in {
>    kafka = handleTest ./kafka.nix {};
>    kanidm = handleTest ./kanidm.nix {};
>    karma = handleTest ./karma.nix {};
> +  kavita = handleTest ./kavita.nix {};

Split tests in a separate commit.
