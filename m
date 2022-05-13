From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: update ldflags
Date: Fri, 13 May 2022 11:04:48 +0000
Message-ID: <167960.c1125935303@nixpkgs.nixlore.dev>
In-Reply-To: <167960@nixpkgs.nixlore.dev>
References: <167960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167960#issuecomment-1125935303
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

talosctl from nixpkgs is still 82M compared to 60M upstream. Considering that from nixpkgs it's dynamically linked and upstream it's statically linked, I expected the opposite. Why is it larger?
