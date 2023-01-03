From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmh: init at 1.7.1
Date: Tue, 03 Jan 2023 14:48:26 +0000
Message-ID: <208848.rc1060656683@nixpkgs.nixlore.dev>
In-Reply-To: <208848.patch.26ecc0c359f6@nixpkgs.nixlore.dev>
References: <208848@nixpkgs.nixlore.dev> <208848.patch.26ecc0c359f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208848#discussion_r1060656683
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nmh/default.nix b/pkgs/tools/networking/nmh/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      a set of programs that are run from the shell.  This allows the user to
> +      utilize the full power of the Unix shell in coordination with nmh.
> +      Various front-ends are available, such as mh-e (an emacs mode), xmh, and
> +      exmh (X11 clients).
> +
> +      nmh was originally based on MH version 6.8.3, and is intended to be a
> +      (mostly) compatible drop-in replacement for MH.
> +      '';

```suggestion

      These tools are mainly useful for writing scripts that manipulating
      claws-mail's mail folders.  Most other mail clients have migrated to
      maildir.
    '';
```
