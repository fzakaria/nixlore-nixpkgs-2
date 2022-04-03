From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argononed: init at unstable-2022-03-26
Date: Sun, 03 Apr 2022 04:46:33 +0000
Message-ID: <166988.rc841159699@nixpkgs.nixlore.dev>
In-Reply-To: <166988.rc841146634@nixpkgs.nixlore.dev>
References: <166988@nixpkgs.nixlore.dev> <166988.rc841146634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166988#discussion_r841159699
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/argononed/default.nix b/pkgs/misc/drivers/argononed/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    install -Dm644 OS/_common/argononed.service $out/lib/systemd/system/argononed.service
> +    install -Dm644 OS/_common/argononed.logrotate $out/etc/logrotate.d/argononed
> +    install -Dm644 LICENSE $out/share/argononed/LICENSE
> +
> +    installShellCompletion --bash --name argonone-cli OS/_common/argonone-cli-complete.bash
> +  '';
> +
> +

![image](https://user-images.githubusercontent.com/5727578/161411956-d68c7532-7043-4cdf-bf81-e4185bc4cd63.png)
It seems nixpkgs-fmt is not catching those
