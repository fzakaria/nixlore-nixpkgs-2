From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/github-runner: add support for ephemeral and PAT registrations
Date: Sun, 14 Aug 2022 07:56:27 +0000
Message-ID: <182189.rc945246317@nixpkgs.nixlore.dev>
In-Reply-To: <182189.rc945176026@nixpkgs.nixlore.dev>
References: <182189@nixpkgs.nixlore.dev> <182189.rc945176026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182189#discussion_r945246317
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -118,6 +122,26 @@ in
> [...]
> +          <listitem><para>Restarts the service after its successful exit</para></listitem>
> +          <listitem><para>On start, wipes the state directory and configures a new runner</para></listitem>
> +        </itemizedlist>
> +
> +        You should only enable this option if <literal>tokenFile</literal> points to a file which contains a
> +        personal access token (PAT). If you're using the option with a registration token, restarting the
> +        service will fail as soon as the registration token expired.
> +      '';

No, I just forgot to adapt it. Good catch, thanks! Will fix.
