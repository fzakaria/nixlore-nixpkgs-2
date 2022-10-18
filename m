From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: Update back to 11.3 on Darwin
Date: Tue, 18 Oct 2022 22:04:01 +0000
Message-ID: <196565.c1283058301@nixpkgs.nixlore.dev>
In-Reply-To: <196565@nixpkgs.nixlore.dev>
References: <196565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196565#issuecomment-1283058301
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but I believe it's inconvenient for the current commits.  They're in a place where even stdenv binaries are missing, and I'm not speaking of possible regressions that haven't been discovered there yet.  Better do that with this pair of commits based on recent `master` or at least `staging-next` branch (though there's still a large rustc regression on `staging-next`).
