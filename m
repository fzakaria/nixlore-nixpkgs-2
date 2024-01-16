From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login and sudo failures possibly due to pam_ccreds issue
Date: Tue, 16 Jan 2024 19:12:37 +0000
Message-ID: <95017.c1894357128@nixpkgs.nixlore.dev>
In-Reply-To: <95017@nixpkgs.nixlore.dev>
References: <95017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95017#issuecomment-1894357128
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be resolved by https://github.com/NixOS/nixpkgs/pull/184553 (set `security.pam.krb5.enabled = false;`).
