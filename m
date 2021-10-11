From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: 2.7.1 -> 2.8.0
Date: Mon, 11 Oct 2021 13:42:47 +0000
Message-ID: <140831.c940044508@nixpkgs.nixlore.dev>
In-Reply-To: <140831@nixpkgs.nixlore.dev>
References: <140831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140831#issuecomment-940044508
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke `python3Packages.ocrmypdf` and by extension paperless{,-ng} and others. I created https://github.com/jbarlow83/OCRmyPDF/issues/843 to that end and I think we should revert this update on staging and wait for the upstream to look into the errors.
