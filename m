From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refresh instance metadata on boot
Date: Sun, 22 Nov 2020 01:37:46 +0000
Message-ID: <104456.rc528266939@nixpkgs.nixlore.dev>
In-Reply-To: <104456.patch.6fd871dec4db@nixpkgs.nixlore.dev>
References: <104456@nixpkgs.nixlore.dev> <104456.patch.6fd871dec4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104456#discussion_r528266939
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -211,6 +211,11 @@
>        and <literal>slaptest</literal> is buggy with schemas directly in the config file.
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       AWS EC2 and OpenStack compute images now re-fetch instance meta data and user data on each boot. For example: stopping an EC2 instance, changing its user data, and restarting the instance will cause it to fetch and apply the new user data instead of the old.

```suggestion
       Amazon EC2 and OpenStack Compute (nova) images now re-fetch instance meta data and user data on each boot. For example: stopping an EC2 instance, changing its user data, and restarting the instance will cause it to fetch and apply the new user data.
```

(nit: product name is Amazon EC2)
