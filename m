From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Mon, 06 Mar 2023 09:56:56 +0000
Message-ID: <217249.c1455819885@nixpkgs.nixlore.dev>
In-Reply-To: <217249@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#issuecomment-1455819885
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@filakhtov thanks! Yes, this looks pretty good now. I think we should be running some more tests (installer tests, systemd-initrd* tests), to make sure there's no new test failures (some of these might already be broken currently).

If there's no new regressions, fine for me to merge this :-)
