From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibmm_2_68: 2.70.0 -> 2.72.0
Date: Sun, 10 Apr 2022 02:37:26 +0000
Message-ID: <168042.r937192914@nixpkgs.nixlore.dev>
In-Reply-To: <168042@nixpkgs.nixlore.dev>
References: <168042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168042#pullrequestreview-937192914
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/glibmm/2.72/glibmm-2.72.0.news) look okay:

> **2.72.0 (stable):**
>
> Glib:
> * MainContext: Add create(MainContextFlags flags) (Kjell Ahlstedt)
>
> Gio:
> * Add AppInfoMonitor (Kjell Ahlstedt, technic93) Issue #97 <https://gitlab.gnome.org/GNOME/glibmm/issues/97>
> * DBus::Proxy: signal_signal() accepts a signal name
> * File: Add move_async() and move_finish()
> * SocketClient: Deprecate set/get/property_tls_validation_flags()
> * TlsCertificate: Add properties private_key, private_key_pem, pkcs11_uri, private_key_pkcs11_uri. Fix the create*() methods.
> * TlsClientConnection.hg: Deprecate set/get/property_validation_flags() (Kjell Ahlstedt)
>
> gmmproc:
> * Add "ignore_deprecations" argument in _WRAP_METHOD() (Kjell Ahlstedt)
>
> Build:
> * Require glib-2.0 >= 2.71.2 (Kjell Ahlstedt)
> * MSVC build: Support VS2022 builds (Chun-wei Fan)
> * Meson build: Specify 'check' option in run_command() Require Meson >= 0.55.0  (Kjell Ahlstedt)

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
