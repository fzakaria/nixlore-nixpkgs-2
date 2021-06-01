From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_crow-translate:_2.8.1_=E2=86=92_2.8.4?=
Date: Tue, 01 Jun 2021 15:46:55 +0000
Message-ID: <125137.c852233024@nixpkgs.nixlore.dev>
In-Reply-To: <125137@nixpkgs.nixlore.dev>
References: <125137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125137#issuecomment-852233024
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir, the issue with your `qt5ct` configuration that overrides icon theme. You should specify icons in `qt5ct` explicitly if you using it.

But why there is no fallback to bundled icons when QT_QPA_PLATFORMTHEME is empty?
