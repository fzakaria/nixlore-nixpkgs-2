From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: crashes when trying to open a file selection dialog
Date: Thu, 25 Jun 2020 00:04:03 +0000
Message-ID: <90645.c649136940@nixpkgs.nixlore.dev>
In-Reply-To: <90645@nixpkgs.nixlore.dev>
References: <90645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90645#issuecomment-649136940
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Thank you, adding `gtk3` as a buildInput fixes the problem. Where do you see a `strictDeps` warning though? Setting `strictDeps` to false doesn't change the build or run output for me (except for timestamps and hashes).
