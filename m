From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable ACPI_FPDT, ACPI_HMAT, ACPI_APEI, ACPI_APEI_GHES, ACPI_DPTF
Date: Sun, 19 Feb 2023 19:37:02 +0000
Message-ID: <209667.c1436073569@nixpkgs.nixlore.dev>
In-Reply-To: <209667@nixpkgs.nixlore.dev>
References: <209667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209667#issuecomment-1436073569
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically fails the build as:

```
GOT: make[1]: Leaving directory '/build/linux-5.15.94/build'
GOT: make: Leaving directory '/build/linux-5.15.94'
error: unused option: ACPI_FPDT
error: unused option: ACPI_HMAT
```

@QuantMint, do you want to give it a go?
