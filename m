From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/caddy: add support for caddy v2 (take 2)
Date: Mon, 07 Sep 2020 07:46:29 +0000
Message-ID: <97217.rc484244215@nixpkgs.nixlore.dev>
In-Reply-To: <97217.rc484200829@nixpkgs.nixlore.dev>
References: <97217@nixpkgs.nixlore.dev> <97217.rc484200829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97217#discussion_r484244215
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -2,35 +2,23 @@
> [...]
> -    import "github.com/caddyserver/caddy/caddy/caddymain"
> -    func main() {
> -      caddymain.EnableTelemetry = false
> -      caddymain.Run()
> -    }
> -    EOF
> -  '';
> +  vendorSha256 = "09vnci9pp8zp7bvn8zj68wslz2nc54nhcd0ll31sqfjbp00215mj";

You're right, it should now be fixed. The tests are still failing for the same unknown reasons, but 2.1.1 now builds successfully.
