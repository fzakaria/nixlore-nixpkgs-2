From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-ui-extras: init at 0.6.2
Date: Tue, 14 Nov 2023 21:27:59 +0000
Message-ID: <247101.c1811352137@nixpkgs.nixlore.dev>
In-Reply-To: <247101@nixpkgs.nixlore.dev>
References: <247101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247101#issuecomment-1811352137
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tst_PhotoEditorPhoto` appears to be flaky, need to look into it (`lomiri-terminal-app` PR keeps FTB cus of it).

Edit: Ah interesting. A local failure was `tst_PhotoEditorPhoto`, on OfBorg it's usually been `tst_PhotoEditorPhotoImageProvider`. Flakiness seems to affect multiple tests.
