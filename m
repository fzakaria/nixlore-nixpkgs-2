From: "rudolfvesely" <rudolfvesely@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serial-unit-testing: init at 0.2.4
Date: Sun, 24 Sep 2023 17:54:12 +0000
Message-ID: <257083.rc1335223474@nixpkgs.nixlore.dev>
In-Reply-To: <257083.rc1335179345@nixpkgs.nixlore.dev>
References: <257083@nixpkgs.nixlore.dev> <257083.rc1335179345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257083#discussion_r1335223474
X-GitHub-Login: rudolfvesely
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serial-unit-testing/package.nix b/pkgs/by-name/se/serial-unit-testing/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Automate testing of serial communication with any serial port device.";
> +    homepage = "https://github.com/markatk/serial-unit-testing";
> +    changelog = "https://github.com/markatk/serial-unit-testing/blob/v${version}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rudolfvesely ];

Thank you for the review. I changed the message and added myself as a maintainer.
