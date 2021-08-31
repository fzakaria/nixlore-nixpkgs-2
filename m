From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add some notes for `Error: Command "upgrade" is not defined.`
Date: Tue, 31 Aug 2021 15:36:13 +0000
Message-ID: <135958.rc699445961@nixpkgs.nixlore.dev>
In-Reply-To: <135958.patch.767bb4e4bbb9@nixpkgs.nixlore.dev>
References: <135958@nixpkgs.nixlore.dev> <135958.patch.767bb4e4bbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135958#discussion_r699445961
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -84,47 +84,93 @@
> [...]
> +    <formalpara>
> +     <title>General notes</title>
> +     <para>
> +      Unfortunately Nextcloud appears to be very stateful when it comes to
> +      managing its own configuration. The config file lives in the home directory
> +      of the <literal>nextcloud</literal> user (by default
> +      <literal>/var/lib/nextcloud/config/config.php</literal>) and is also used to
> +      track several states of the application (e.g. whether installed or not).

```suggestion
      track several states of the application (e.g., whether installed or not).
```

In the Nix Package Manager Guide `e.g.` is often written with a comma. With a comma seems to be more "modern".
