From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: remove dashboard
Date: Tue, 25 Jan 2022 02:55:54 +0000
Message-ID: <150622.rc791317351@nixpkgs.nixlore.dev>
In-Reply-To: <150622.rc768434031@nixpkgs.nixlore.dev>
References: <150622@nixpkgs.nixlore.dev> <150622.rc768434031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150622#discussion_r791317351
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -65,6 +65,12 @@
> [...]
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          <literal>services.kubernetes.addons.dashboard</literal> was
> +          removed due to it being an outdated version.
> +        </para>
> +      </listitem>

Starting to wonder if instead of going through the hassle of removing the addon manager we should just deprecate the current kubernetes module and start over on a new module as we've discussed previously.
