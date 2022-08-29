From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.inotify: init at 3.0.0
Date: Mon, 29 Aug 2022 18:39:21 +0000
Message-ID: <188630.rc957679356@nixpkgs.nixlore.dev>
In-Reply-To: <188630.rc956757738@nixpkgs.nixlore.dev>
References: <188630@nixpkgs.nixlore.dev> <188630.rc956757738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188630#discussion_r957679356
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/inotify/default.nix b/pkgs/development/php-packages/inotify/default.nix
> @@ -0,0 +1,19 @@
> +{ buildPecl
> +, lib

I have to admit that "mess" is not the proper word here.

What I meant was the fact that when one want to contribute to an open-source project, the look and feel of the contribution should match what's already existing.
I notice that none of the [php-packages](https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/development/php-packages/) has adopted this style of writing the parameters.

>  Let's not discuss these things on a case-by-case basis, as soon as there's agreement on a formatter & code-style it'll be consistent anyways.

Even if I agree with the comment of the author, I still believe that it would be a better option to refactor all the `php-packages` at once in a row than having a mix of different styles, which might introduce confusion for potential new contributors (_should I do like this or like that?_). This is what I wrongly named "a mess".
