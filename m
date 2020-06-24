From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Wed, 24 Jun 2020 11:44:04 +0000
Message-ID: <91213.rc444834615@nixpkgs.nixlore.dev>
In-Reply-To: <91213.patch.75b01e7bd0e1@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev> <91213.patch.75b01e7bd0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#discussion_r444834615
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -657,6 +657,11 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
>       since Nextcloud doesn't support upgrades across multiple major versions.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The packages perl, rsync and strace where removed from systemPackages. If you need them, install them again with <literal>environment.systemPackages = with pkgs; [ perl rsync strace ];</literal> in your <literal>configuration.nix</literal>.

```suggestion
      The packages <package>perl</package>, <package>rsync</package> and <package>strace</package> where removed from <option>systemPackages</option>. If you need them, install them again with <code><xref linkend="opt-environment.systemPackages"/> = with pkgs; [ perl rsync strace ];</code> in your <filename>configuration.nix</filename>.
```
Compare [```](https://tdg.docbook.org/tdg/5.1/code.html#element.db.code.6)  and [`<literal>`](https://tdg.docbook.org/tdg/5.1/literal.html#element.db.literal.6).
