From: "thtrf" <thtrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XAMPP
Date: Thu, 05 Dec 2024 16:42:31 +0000
Message-ID: <189105.c2520883955@nixpkgs.nixlore.dev>
In-Reply-To: <189105@nixpkgs.nixlore.dev>
References: <189105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189105#issuecomment-2520883955
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that it is not necessary to package XAMPP for Nix because the components it provides — Apache, MySQL (or MariaDB), and PHP — are already available as individual packages (some as modules) in nixpkgs. These components can be combined.
