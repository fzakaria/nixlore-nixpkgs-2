From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-tweaks: patch python script in libexec
Date: Sat, 02 Oct 2021 17:25:01 +0000
Message-ID: <140236.c932788119@nixpkgs.nixlore.dev>
In-Reply-To: <140236@nixpkgs.nixlore.dev>
References: <140236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140236#issuecomment-932788119
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. That should likely do but perhaps we could prevent double wrapping as per https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped and then just use `wrapPython` on this program.
