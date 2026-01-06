From: "Crocmagnon" <Crocmagnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM doesn't work with fingerprint login (fprintd)
Date: Tue, 06 Jan 2026 22:45:26 +0000
Message-ID: <239770.c3716633414@nixpkgs.nixlore.dev>
In-Reply-To: <239770@nixpkgs.nixlore.dev>
References: <239770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239770#issuecomment-3716633414
X-GitHub-Login: Crocmagnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#466094 sets `security.pam.services.kde.fprintAuth = false;` (thanks).

Are there downsides to setting `security.pam.services.login.fprintAuth = false;` as well? Should we also make a PR for this?
