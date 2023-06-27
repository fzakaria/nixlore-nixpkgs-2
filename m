From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clatd: init at 1.6
Date: Tue, 27 Jun 2023 00:35:03 +0000
Message-ID: <239990.rc1242990728@nixpkgs.nixlore.dev>
In-Reply-To: <239990.patch.be257f618d4a@nixpkgs.nixlore.dev>
References: <239990@nixpkgs.nixlore.dev> <239990.patch.be257f618d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239990#discussion_r1242990728
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/clatd/default.nix b/pkgs/tools/networking/clatd/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:

```suggestion
, perl
}:
```
