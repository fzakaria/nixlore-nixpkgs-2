From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Fri, 26 Jun 2020 07:33:50 +0000
Message-ID: <91518.c650028053@nixpkgs.nixlore.dev>
In-Reply-To: <91518@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#issuecomment-650028053
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a problem in that `mkFont` doesn't handle multiple outputs. Until Pango is released with a fix to this [issue](https://gitlab.gnome.org/GNOME/pango/-/issues/457), putting bdf/pcf fonts in the same output as otb will effectively break both in most GTK applications.
