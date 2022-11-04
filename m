From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Fri, 04 Nov 2022 10:59:34 +0000
Message-ID: <199150.rc1013877442@nixpkgs.nixlore.dev>
In-Reply-To: <199150.rc1011651139@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev> <199150.rc1011651139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#discussion_r1013877442
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -974,22 +974,129 @@
> [...]
> +                  <xref linkend="opt-services.grafana.provision.dashboards.settings.apiVersion" />).
> +                </para>
> +              </listitem>
> +              <listitem>
> +                <para>
> +                  Instead of declaring datasources and dashboards in
> +                  pure Nix, it’s also possible to specify configuration
> +                  directories with YAML instead using

Good catch, we only support single files here.
