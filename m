From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Fri, 10 Mar 2023 19:52:30 +0000
Message-ID: <220515.rc1132816976@nixpkgs.nixlore.dev>
In-Reply-To: <220515.rc1132722853@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev> <220515.rc1132722853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#discussion_r1132816976
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/shavee/default.nix b/pkgs/applications/misc/shavee/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +                  cp target/release/libshavee_pam.so $out/lib/
> +                '';
> +
> +  meta = with lib; {
> +    description = "A Program to automatically decrypt and mount ZFS datasets using Yubikey HMAC as 2FA or any File on USB/SFTP/HTTPS.";
> +    homepage = "https://github.com/ashuio/shavee";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [jasonodoom];

It's probably better to add yourself to the maintainer list instead of adding a package without maintainer.
