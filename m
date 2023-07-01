From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME updates 2023-07-01
Date: Sat, 01 Jul 2023 19:16:53 +0000
Message-ID: <240927.r1508875589@nixpkgs.nixlore.dev>
In-Reply-To: <240927@nixpkgs.nixlore.dev>
References: <240927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240927#pullrequestreview-1508875589
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Read NEWS and skimmed upstream diffs, changes look okay.

- Verified that changing Preferences in an installed web app no longer overwrites the symlink in `~/.local/share/applications`, where it did before. (https://gitlab.gnome.org/GNOME/epiphany/-/commit/828cb9e92878633b6f36e9b238a6081759ad96db)

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
