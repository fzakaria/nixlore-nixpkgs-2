From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: Upgrade tesseract; python3Packages.ocrmypdf: Upgrade tesseract
Date: Wed, 21 Sep 2022 15:03:25 +0000
Message-ID: <192249.c1253841090@nixpkgs.nixlore.dev>
In-Reply-To: <192249@nixpkgs.nixlore.dev>
References: <192249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192249#issuecomment-1253841090
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not fix out of memory issues for that document with 4GB supplied to the VM, but probably still a worthwhile upgrade.

Edit: Also ooms with 8GB.

Edit: Tested that the ingestion pipeline otherwise still works. I'm done here.
