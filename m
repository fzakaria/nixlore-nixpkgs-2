From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unihan-database: 12.1.0 -> 14.0.0
Date: Tue, 02 Aug 2022 19:37:02 +0000
Message-ID: <179866.c1203135058@nixpkgs.nixlore.dev>
In-Reply-To: <179866@nixpkgs.nixlore.dev>
References: <179866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179866#issuecomment-1203135058
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to break `gucharmap` build because it relies on `unihan-database.src` containing a zip archive.
