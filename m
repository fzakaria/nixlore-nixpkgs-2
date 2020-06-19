From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Fri, 19 Jun 2020 09:04:08 +0000
Message-ID: <91046.rc442720982@nixpkgs.nixlore.dev>
In-Reply-To: <91046.rc442718455@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev> <91046.rc442718455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#discussion_r442720982
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.xml b/nixos/doc/manual/development/running-nixos-tests-interactively.xml
> @@ -6,8 +6,7 @@
>   <title>Running Tests interactively</title>
> 
>   <para>
> -  The test itself can be run interactively. This is particularly useful when
> -  developing or debugging a test:
> +  The test itself can be run interactively. This is particularly useful when developing or debugging a test:

The indent has been reformated that way by the docbook auto-formatter.

See the original post of this PR:

> Note: some diffs in the running-nixos-tests-interactively.xml file are coming from the docbook autoformater after running make. I decided to bit the bullet and these diffs, preventing any future reformatting. I can undo this if necessary.

Do we want to disable this format pass to keep the nice wrapping?
