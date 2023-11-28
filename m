From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upgrading 22.11 -> 23.05 removes everything from `/sys/class/backlight`
Date: Tue, 28 Nov 2023 23:57:25 +0000
Message-ID: <225902.c1830965026@nixpkgs.nixlore.dev>
In-Reply-To: <225902@nixpkgs.nixlore.dev>
References: <225902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225902#issuecomment-1830965026
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the faulty option was `acpi_backlight=none`. Either replace it with `acpi_backlight=native` or remove it from the `boot.kernelParams` list
