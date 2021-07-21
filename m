From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nym: 0.10.0 -> 0.11.0
Date: Wed, 21 Jul 2021 23:40:50 +0000
Message-ID: <130994.rc674413855@nixpkgs.nixlore.dev>
In-Reply-To: <130994.patch.7fe9411a1ba6@nixpkgs.nixlore.dev>
References: <130994@nixpkgs.nixlore.dev> <130994.patch.7fe9411a1ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130994#discussion_r674413855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nym/ignore-upgrade-tests.patch b/pkgs/applications/networking/nym/ignore-upgrade-tests.patch
> @@ -0,0 +1,20 @@
> [...]
> +index 98e00525..864609de 100644
> +--- a/mixnode/src/commands/upgrade.rs
> ++++ b/mixnode/src/commands/upgrade.rs
> +@@ -448,6 +448,7 @@ mod upgrade_tests {
> +     use serial_test::serial;
> + 
> +     #[test]
> ++    #[ignore]

Please use checkFlags instead https://github.com/NixOS/nixpkgs/blob/314cf1949b181a1362b96c2e0421f9710a8fe607/pkgs/applications/blockchains/alfis/default.nix#L24
