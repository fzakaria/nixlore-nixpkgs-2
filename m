From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bupstash: init at 0.6.4
Date: Sun, 10 Jan 2021 09:27:35 +0000
Message-ID: <108638.rc554537762@nixpkgs.nixlore.dev>
In-Reply-To: <108638.patch.0380ee437b95@nixpkgs.nixlore.dev>
References: <108638@nixpkgs.nixlore.dev> <108638.patch.0380ee437b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108638#discussion_r554537762
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bupstash/default.nix b/pkgs/tools/backup/bupstash/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    installManPage doc/man/*.[1-9]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Easy and efficient encrypted backups.";

Small nitpick, but following [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md), `meta.description` should not have a period at the end.
