From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 18:24:43 +0000
Message-ID: <157329.rc800938338@nixpkgs.nixlore.dev>
In-Reply-To: <157329.rc800871293@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.rc800871293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800938338
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/activation-script.section.xml b/nixos/doc/manual/from_md/activation-script.section.xml
> @@ -0,0 +1,33 @@
> [...]
> +  # supportsDryActivation = true;
> +  text = ''
> +    echo &quot;Hello from the activation script!&quot;
> +  '';
> +};
> +</programlisting>
> +  <para>
> +    This example creates an activation script snippet that is run after

You will re-generate the xml docs before merging, right?
