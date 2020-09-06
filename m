From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer: enable sshd by default
Date: Sun, 06 Sep 2020 18:27:04 +0000
Message-ID: <96991.rc484100191@nixpkgs.nixlore.dev>
In-Reply-To: <96991.rc484098864@nixpkgs.nixlore.dev>
References: <96991@nixpkgs.nixlore.dev> <96991.rc484098864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96991#discussion_r484100191
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -70,9 +70,12 @@
> [...]
> -    <literal>nixos</literal> with <command>passwd</command> to be able to login.
> +    can use activated SSH daemon. You need to copy your ssh key to either
> +    <literal>/home/nixos/.ssh/authorized_keys</literal> or
> +    <literal>/root/.ssh/authorized_keys</literal> (Tipp: For headless machines, this
> +    can be done by modifying the installer).  Alternativly you must set a password
> +    for either <literal>root</literal> or <literal>nixos</literal> with
> +    <command>passwd</command> to be able to login.
>     </para>

Improved.
