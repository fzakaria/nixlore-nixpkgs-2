From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME gtd app
Date: Tue, 04 Aug 2020 19:48:16 +0000
Message-ID: <93370.c668791315@nixpkgs.nixlore.dev>
In-Reply-To: <93370@nixpkgs.nixlore.dev>
References: <93370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93370#issuecomment-668791315
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it should be part of pyxdg. I would recommend using `python3.pkgs.buildPythonApplication` and adding the python modules to `propagatedBuildInputs` instead of `stdenv.mkDerivation`. Also add `format = "other";` and `meson` and `ninja` to `nativeBuildInputs`.
