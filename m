From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: remove poppler_gi variant
Date: Tue, 28 Mar 2023 16:29:26 +0000
Message-ID: <223577.c1487246766@nixpkgs.nixlore.dev>
In-Reply-To: <223577@nixpkgs.nixlore.dev>
References: <223577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223577#issuecomment-1487246766
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poppler actually consists of three (or four) different libraries: the native C++ API, GObject-based API and Qt-based API. `gobject-introspection` only really makes sense for the GObject API. Ideally, we would have packages that are non-overlapping.
