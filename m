From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtimelog: unstable-2020-05-16 -> unstable-2023-10-05 & cleanup
Date: Sun, 08 Oct 2023 07:28:05 +0000
Message-ID: <259395.r1663175709@nixpkgs.nixlore.dev>
In-Reply-To: <259395@nixpkgs.nixlore.dev>
References: <259395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259395#pullrequestreview-1663175709
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm now running this PR on NixOS 23.05 x86_64-linux:

- functionality is working fine (based on ad-hoc testing).
- it's nice to have the .desktop file properly defined.
- the derivation appears to be cleaner.

Should the code be run through a formatter such as [alejandra](https://github.com/kamadorueda/alejandra)? (based on CONTRIBUTING.md stating that attribute sets that span multiple lines should be formatted one element per line).

Thanks!

Reviewed-by: akgrant43 <akgrant43@users.noreply.github.com>
