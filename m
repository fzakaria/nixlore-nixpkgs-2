From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Bind to localhost by default
Date: Mon, 29 Aug 2022 19:34:58 +0000
Message-ID: <188644.rc957724412@nixpkgs.nixlore.dev>
In-Reply-To: <188644@nixpkgs.nixlore.dev>
References: <188644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188644#discussion_r957724412
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -407,6 +407,15 @@
>            been removed due to lack of upstream maintenance.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          The <literal>services.vaultwarden.config</literal> NixOS
> +          option default value was changed to make Vaultwarden listen
> +          only localhost, following the

"listen only *on* localhost"?
