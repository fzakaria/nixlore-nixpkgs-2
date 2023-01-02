From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Mon, 02 Jan 2023 04:45:21 +0000
Message-ID: <144452.c1368654561@nixpkgs.nixlore.dev>
In-Reply-To: <144452@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#issuecomment-1368654561
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The s3 has a RISC-V based coprocessor. See https://docs.espressif.com/projects/esp-idf/en/latest/esp32s3/api-reference/system/ulp-risc-v.html

Good point. Support for that would need a separate target (possibly "esp32s3ulp" or "esp32ulp").
