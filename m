From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Thu, 10 Jun 2021 18:04:52 +0000
Message-ID: <113661.rc649411136@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.14e3a39c6667@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.14e3a39c6667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649411136
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/switchs.nix b/lib/switchs.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +       if the variables p are not functions,
> +       they are converted to a `equal p`
> +       if `out` is missing then `default-out` is taken
> +
> +     Example:
> +       ```nix
> +       let test = v1: v2: with versions; switch [ v1 v2 ] [

I'm not sure what is the purpose of `with versions;` in this example. Did you originally intend to have a more realistic example, changed your mind, and forgot to remove `with versions;`?
