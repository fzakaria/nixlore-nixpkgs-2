From: "felix-andreas" <felix-andreas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 27 Jul 2021 14:08:57 +0000
Message-ID: <130380.rc677487259@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.a66bcfe997af@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.a66bcfe997af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r677487259
X-GitHub-Login: felix-andreas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pantheon.nix b/nixos/tests/pantheon.nix
> @@ -45,8 +45,8 @@ import ./make-test-python.nix ({ pkgs, ...} :
>      with subtest("Check if pantheon session components actually start"):
>          machine.wait_until_succeeds("pgrep gala")
>          machine.wait_for_window("gala")
> -        machine.wait_until_succeeds("pgrep wingpanel")
> -        machine.wait_for_window("wingpanel")
> +        machine.wait_until_succeeds("pgrep io.elementary")

shouldn't this also be `io.elementary.wingpanel` ?
