From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rssh: init at unstable-2023-01-09
Date: Wed, 12 Apr 2023 04:02:25 +0000
Message-ID: <209962.rc1163571233@nixpkgs.nixlore.dev>
In-Reply-To: <209962.rc1131673273@nixpkgs.nixlore.dev>
References: <209962@nixpkgs.nixlore.dev> <209962.rc1131673273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209962#discussion_r1163571233
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_rssh/default.nix b/pkgs/os-specific/linux/pam_rssh/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # How do disable specific tests?
> +  # checkFlags = [
> +  #   # Expects $USER and $SSH_AUTH_SOCK
> +  #   "--skip=lib::tests::sshagent_list_identities"
> +  #   "--skip=lib::tests::sshagent_auth"
> +  #   "--skip=lib::tests::sshagent_more_auth"
> +  #   "--skip=lib::tests::parse_user_authorized_keys"
> +  # ];

Same error message :frowning_face:
