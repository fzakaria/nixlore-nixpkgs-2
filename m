From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Tue, 04 Apr 2023 02:53:27 +0000
Message-ID: <224451.c1495268309@nixpkgs.nixlore.dev>
In-Reply-To: <224451@nixpkgs.nixlore.dev>
References: <224451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451#issuecomment-1495268309
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK well it's still achievable with this CRAN based script with a minor
edit. You can fetch the package index from POSIT on a given date, but
fetch the packages from official CRAN. It should be a matter of just
pointing the available.packages function at the POSIT url, and the rest
of the script should work unmodified.
