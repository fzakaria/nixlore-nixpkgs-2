From: "Conan-Kudo" <Conan-Kudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Tue, 22 Dec 2020 05:53:59 +0000
Message-ID: <107126.c749355490@nixpkgs.nixlore.dev>
In-Reply-To: <107126@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#issuecomment-749355490
X-GitHub-Login: Conan-Kudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rb2k I would suggest enabling SQLite rpmdb because [Fedora 33 uses SQLite RPMDB](https://fedoraproject.org/wiki/Changes/Sqlite_Rpmdb), and it would be pretty much impossible to read an archived rpmdb from these operating systems without support.
