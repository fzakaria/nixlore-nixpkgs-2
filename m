From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: remove dashboard
Date: Fri, 17 Dec 2021 00:47:52 +0000
Message-ID: <150622.rc771018509@nixpkgs.nixlore.dev>
In-Reply-To: <150622.rc768434031@nixpkgs.nixlore.dev>
References: <150622@nixpkgs.nixlore.dev> <150622.rc768434031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150622#discussion_r771018509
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

Having looked at the code a bit more it seems removing everything at once will be a largish PR that needs to be well tested. Just removing the dashboard is trivial and an easy merge so I'll leave this PR as it is and do the addon manager in another.
