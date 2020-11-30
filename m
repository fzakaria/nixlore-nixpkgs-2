From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: make Postfix support optional (provided you configure the MTA yourself)
Date: Mon, 30 Nov 2020 12:04:12 +0000
Message-ID: <105397.rc532547649@nixpkgs.nixlore.dev>
In-Reply-To: <105397.rc532528718@nixpkgs.nixlore.dev>
References: <105397@nixpkgs.nixlore.dev> <105397.rc532528718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105397#discussion_r532547649
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -250,6 +250,18 @@
>    <title>Other Notable Changes</title>
> 
>    <itemizedlist>
> +   <listitem>
> +    <para>
> +     The Mailman NixOS module (<literal>services.mailman</literal>)

oh well, I'm running a bisect now, I should make separate worktrees for when I bisect :rofl:

don't worry I'll make a new worktree in RAM real quick
