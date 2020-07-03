From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Fri, 03 Jul 2020 10:59:20 +0000
Message-ID: <91504.c653489004@nixpkgs.nixlore.dev>
In-Reply-To: <91504@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#issuecomment-653489004
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The paths come from here:

https://gitlab.gnome.org/GNOME/evolution-ews/-/blob/ad2d6373b8b6c3b83790ceb454256b6547256455/CMakeLists.txt#L206-213

You can override them using `PKG_CONFIG_$PACKAGE_$VARIABLE` environment variable, where `$PACKAGE` and `$VARIABLE` are uppercased names with non-alphanumeric characters replaced by underscores, for example `PKG_CONFIG_CAMEL_1_2_CAMEL_PROVIDERDIR` (see `pkg-config (1)`).
