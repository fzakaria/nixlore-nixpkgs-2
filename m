From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/release-process: remove
Date: Tue, 12 Jan 2021 16:48:47 +0000
Message-ID: <107140.rc555920393@nixpkgs.nixlore.dev>
In-Reply-To: <107140.patch.f4ff26186c0c@nixpkgs.nixlore.dev>
References: <107140@nixpkgs.nixlore.dev> <107140.patch.f4ff26186c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107140#discussion_r555920393
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
> @@ -8,359 +8,9 @@
>    <title>Release process</title>
> 
>    <para>
> -   Going through an example of releasing NixOS 19.09:
> +   This section has been moved to <link xlink:href="https://github.com/NixOS/release-wiki">the release wiki</link>.

It doesn't make sense to link it to the wiki like this. Instead there needs to be a section explaining the how and why of the release process, and then say "If you're interested in how a NixOS release actually happens please see https://nixos.github.io/release-wiki/` and that's the rendered link. Speaking of which the github action is failing there. 

Edit: should be fixed now
