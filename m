From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak dsniff by partially reverting a commit to libpcap
Date: Sun, 21 Jun 2020 12:34:06 +0000
Message-ID: <91221.c647122289@nixpkgs.nixlore.dev>
In-Reply-To: <91221@nixpkgs.nixlore.dev>
References: <91221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91221#issuecomment-647122289
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We typically build `static` separately. If it is however being built already anyway, you could create a `"static"` output and move it there. That is, however, not very common in Nixpkgs.
