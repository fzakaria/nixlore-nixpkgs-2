From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Mon, 17 May 2021 09:09:20 +0000
Message-ID: <107938.rc633361140@nixpkgs.nixlore.dev>
In-Reply-To: <107938.patch.5f2f9e297f9c@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev> <107938.patch.5f2f9e297f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#discussion_r633361140
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.xml b/nixos/modules/services/backup/borgbackup.xml
> @@ -117,18 +117,27 @@ ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID78zmOyA+5uPG4Ot0hfAy+sLDPU1L4AiIoRYEIVbbQ/
> [...]
> -  <para>The following few commands (run as root) let you test your backup.
> -      <programlisting>
> -> nixos-rebuild switch
> +  <section xml:id="opt-services-backup-borgbackup-testing">
> +   <title>Testing remote backups</title>
> +   <para>Every job has a corresponding wrapper script installed into <xref linkend="opt-environment.systemPackages"/>. Inspect the wrapper variables by reading <filename>/run/current-system/sw/bin/borg-job-&lt;NAME&gt;</filename>. This script can be used to test backups or manage your remote repo.
> +   </para>
> +   <para>The following few commands (run as root) show how to test your backup.

```suggestion
   <para>The following few commands show how to test your backup.
```
A `#` should be clear enough.
