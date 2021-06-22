From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on sshfs file systems
Date: Tue, 22 Jun 2021 14:10:50 +0000
Message-ID: <127783.rc656261034@nixpkgs.nixlore.dev>
In-Reply-To: <127783.rc656202019@nixpkgs.nixlore.dev>
References: <127783@nixpkgs.nixlore.dev> <127783.rc656202019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127783#discussion_r656261034
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/sshfs-file-systems.section.md b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
> @@ -0,0 +1,111 @@
> +# SSHFS File Systems {#sec-sshfs-file-systems}
> +
> +[SSHFS](sshfs) is a [FUSE](fuse) filesystem that allows easy access to
> +directories on a remote machine using the SSH File Transfer Protocol (SFTP).
> +It means that if you have SSH access to a machine, no additional setup is
> +needed to mount a directory.

Ok, I'll reformat. I guess it will keep the diffs readable but It's kind of contrary to the philosophy of markdown, though: the plaintext should be as readable as the rendered document.
