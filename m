From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: 5 -> 6
Date: Tue, 18 May 2021 15:50:14 +0000
Message-ID: <122759.c843286818@nixpkgs.nixlore.dev>
In-Reply-To: <122759@nixpkgs.nixlore.dev>
References: <122759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122759#issuecomment-843286818
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda There are some breakages in the packages, namely everything that uses Range since Gtk.Range and System.Range collides now. For bless I needed an update to fix it #123532
