From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: remove dashboard
Date: Tue, 14 Dec 2021 08:54:31 +0000
Message-ID: <150622.rc768438082@nixpkgs.nixlore.dev>
In-Reply-To: <150622.rc768434031@nixpkgs.nixlore.dev>
References: <150622@nixpkgs.nixlore.dev> <150622.rc768434031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150622#discussion_r768438082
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

I don't think its been updated since it was added, we've also had an issue about it open for over a year with no action.

Even if we update it now I doubt it will be maintained going forward.
