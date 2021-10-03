From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libressl: 3.2.5 -> 3.4.0, enable tests, add patch for CVE-2021-41581
Date: Sun, 03 Oct 2021 16:05:38 +0000
Message-ID: <139545.c932979698@nixpkgs.nixlore.dev>
In-Reply-To: <139545@nixpkgs.nixlore.dev>
References: <139545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139545#issuecomment-932979698
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, including patch for https://nvd.nist.gov/vuln/detail/CVE-2021-41581 now - a single byte stack over-read.

Also enabling tests, passing for me on linux x86_64 and macos 10.15.
