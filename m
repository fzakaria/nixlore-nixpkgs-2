From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl libhwy updates plus fixes
Date: Sun, 04 Dec 2022 09:42:22 +0000
Message-ID: <204030.c1336361612@nixpkgs.nixlore.dev>
In-Reply-To: <204030@nixpkgs.nixlore.dev>
References: <204030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204030#issuecomment-1336361612
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if that CVE even applies to us. In the issue thread, they say the DoS can only be triggered when libjxl is built with address sanitizer.
I could not reproduce the crash with the libjxl 0.6.1 from nixos-22.11.

If we wanted to be extra sure, we could backport the fix (https://github.com/libjxl/libjxl/commit/aff17c4a57eb1e4d7ef00ea728d33cdb5b2ca9da).
