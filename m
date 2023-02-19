From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable ACPI_FPDT, ACPI_HMAT, ACPI_APEI, ACPI_APEI_GHES, ACPI_DPTF
Date: Sun, 19 Feb 2023 20:14:11 +0000
Message-ID: <209667.c1436082653@nixpkgs.nixlore.dev>
In-Reply-To: <209667@nixpkgs.nixlore.dev>
References: <209667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209667#issuecomment-1436082653
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tentative fix: [#217218](https://github.com/NixOS/nixpkgs/pull/217218)
It is still unclear why cross compiling for risc-v didn't fail, there might be some cross compiling related bug in:
[generate-config.pl](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generate-config.pl)
