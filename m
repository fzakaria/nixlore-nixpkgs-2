From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_json-glib:_1.4.4_=E2=86=92_1.6.2?=
Date: Wed, 10 Feb 2021 22:58:16 +0000
Message-ID: <112686.c777091561@nixpkgs.nixlore.dev>
In-Reply-To: <112686@nixpkgs.nixlore.dev>
References: <112686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112686#issuecomment-777091561
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, weird. Maybe something `gh` does?

**Edit:** yeah, looks like it inserts BOM: https://github.com/cli/cli/blob/fc3f5174190a2224a787f683bf02104f161e84b5/pkg/surveyext/editor_manual.go#L30-L38
