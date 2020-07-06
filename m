From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom crashes when opening the "select file" modal
Date: Mon, 06 Jul 2020 18:38:41 +0000
Message-ID: <92487.c654401210@nixpkgs.nixlore.dev>
In-Reply-To: <92487@nixpkgs.nixlore.dev>
References: <92487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92487#issuecomment-654401210
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit caused a regression but that should have been fixed by https://github.com/NixOS/nixpkgs/commit/e544e03110063eee62ca1f1b407c4f7e0739c432

What is the content of atom/electron file? There should be gtk's gsettings-schemas in `XDG_DATA_DIRS`.
