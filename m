From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Thu, 03 Nov 2022 09:52:49 +0000
Message-ID: <199150.rc1012689775@nixpkgs.nixlore.dev>
In-Reply-To: <199150.rc1012661666@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev> <199150.rc1012661666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#discussion_r1012689775
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -974,22 +974,129 @@
> [...]
> +              <literal>&lt;INI section name&gt;_&lt;Key Name&gt;</literal>.
> +              Further details are outlined in the
> +              <link xlink:href="https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#override-configuration-with-environment-variables">configuration
> +              reference</link>.
> +            </para>
> +            <para>
> +              Alternatively you can also set all your values from
> +              <literal>extraOptions</literal> to

Ohh you're absolutely right, I forgot about that!

(The documentation can stay as-is though I think).
