From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: Default to INFO logLevel (upstream default)
Date: Sun, 11 Oct 2020 22:20:24 +0000
Message-ID: <100255.rc502973449@nixpkgs.nixlore.dev>
In-Reply-To: <100255.patch.a48fea4c5e53@nixpkgs.nixlore.dev>
References: <100255@nixpkgs.nixlore.dev> <100255.patch.a48fea4c5e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100255#discussion_r502973449
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -205,6 +210,15 @@ in
>            defined in <filename>/etc/fail2ban/action.d</filename>,
>            while filters are defined in
>            <filename>/etc/fail2ban/filter.d</filename>.
> +
> +          NixOS comes with a default <literal>sshd</literal> jail;
> +          for it to work well, you should set

The wording makes it sound like action is required here under any scenario.
