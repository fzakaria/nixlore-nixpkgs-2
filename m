From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: convert assertions and warnings section to CommonMark
Date: Tue, 08 Jun 2021 02:58:05 +0000
Message-ID: <125604.rc647074200@nixpkgs.nixlore.dev>
In-Reply-To: <125604.rc646219166@nixpkgs.nixlore.dev>
References: <125604@nixpkgs.nixlore.dev> <125604.rc646219166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125604#discussion_r647074200
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/development/assertions.section.xml b/nixos/doc/manual/from_md/development/assertions.section.xml
> @@ -0,0 +1,58 @@
> [...]
> +      This example, extracted from the
> +      <link xlink:href="https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/services/logging/syslogd.nix"><literal>syslogd</literal>
> +      module</link> shows how to use <literal>assertions</literal>.
> +      Since there can only be one active syslog daemon at a time, an
> +      assertion is useful to prevent such a broken system from being
> +      built.
> +    </para>
> +    <programlisting language="bash">

Let's do that as a separate PR.
