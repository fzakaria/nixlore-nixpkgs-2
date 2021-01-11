From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: allow stripping gcc libraries
Date: Mon, 11 Jan 2021 20:03:25 +0000
Message-ID: <108060.c758190625@nixpkgs.nixlore.dev>
In-Reply-To: <108060@nixpkgs.nixlore.dev>
References: <108060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108060#issuecomment-758190625
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it this doesn't yet fix the issue of inadvertant glibc references when cross compiling to a different arch is that correct? Is that because strip would otherwise mis-interpret the libraries involved?
