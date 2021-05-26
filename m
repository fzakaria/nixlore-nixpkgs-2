From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: build with nss by default for signature support
Date: Wed, 26 May 2021 06:17:30 +0000
Message-ID: <124294.c848494281@nixpkgs.nixlore.dev>
In-Reply-To: <124294@nixpkgs.nixlore.dev>
References: <124294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124294#issuecomment-848494281
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might as well `s/(mkFlag utils "UTILS")/(mkFlag (!minimal) "UTILS")/` and drop the `utils` parameter.
