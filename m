From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fftw:_convert_to_pname+version,_use_https_for_f?= =?utf-8?q?etching,_expose_withDo=E2=80=A6?=
Date: Fri, 14 Jan 2022 09:44:42 +0000
Message-ID: <154906.c1012962485@nixpkgs.nixlore.dev>
In-Reply-To: <154906@nixpkgs.nixlore.dev>
References: <154906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154906#issuecomment-1012962485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review fails with: error: attribute 'bijiben' missing

bijiben is an alias to gnome notes and nixpkgs-review lately disables aliases. I am not sure why ofborg lists them and how to fix that. Easy workaround is to add ``--eval local``.
