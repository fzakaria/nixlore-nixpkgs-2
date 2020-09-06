From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer: enable sshd by default
Date: Sun, 06 Sep 2020 18:13:29 +0000
Message-ID: <96991.rc484098997@nixpkgs.nixlore.dev>
In-Reply-To: <96991.patch.a5872edf2f61@nixpkgs.nixlore.dev>
References: <96991@nixpkgs.nixlore.dev> <96991.patch.a5872edf2f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96991#discussion_r484098997
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -864,6 +864,10 @@ CREATE ROLE postgres LOGIN SUPERUSER;
>       Default algorithm for ZRAM swap was changed to <literal>zstd</literal>.
>     </para>
>     </listitem>
> +   <listitem>
> +    The installer now enables sshd by default. This improves installation on headless machines especially ARM single-board-computer.
> +    To be able to login either a password or ssh key must be set for root or the nixos user.

```suggestion
    To login through ssh, either a password or an ssh key must be set for the root user or the nixos user.
```

Reduce the risks of miscommunication, the local console still has auto-login. Additionally (maybe?) make the phrasing less disjointed?
