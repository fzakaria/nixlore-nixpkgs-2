From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibmm: 2.66.2 -> 2.66.3
Date: Tue, 03 May 2022 10:05:28 +0000
Message-ID: <171373.r960161716@nixpkgs.nixlore.dev>
In-Reply-To: <171373@nixpkgs.nixlore.dev>
References: <171373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171373#pullrequestreview-960161716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/glibmm/2.66/glibmm-2.66.3.news) look okay:

> 2.66.3 (stable):
> 
> Glib, Gio:
> * Declare some copy constructors =default,  avoiding warnings from the clang++ compiler  (Kjell Ahlstedt)
> 
> Gio:
> * TlsCertificate: Fix the create*() methods  (Kjell Ahlstedt)
> 
> gmmproc:
> * Add "ignore_deprecations" argument in _WRAP_METHOD()  (Kjell Ahlstedt)
> 
> Build with Meson:
> * MSVC build: Support Visual Studio 2022  (Chun-wei Fan)
> * Specify 'check' option in run_command()
> * Check if Perl is required for building documentation (Kjell Ahlstedt)

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
