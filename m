From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.66.4 -> 2.66.8
Date: Wed, 10 Mar 2021 14:37:18 +0000
Message-ID: <115436.c795510858@nixpkgs.nixlore.dev>
In-Reply-To: <115436@nixpkgs.nixlore.dev>
References: <115436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115436#issuecomment-795510858
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch looks okay, we did not have multi-directory support before either.

I do worry about the hardening a bit but, presumably, we use setuid/setcap less often and Fedora people fixed most of the regressions (e.g. GNOME keyring mentioned in the changelogs).

Otherwise, the listed changes in the changelogs look okay.
