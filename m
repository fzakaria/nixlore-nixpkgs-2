From: "DiCaius" <DiCaius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `No such file or directory` during postInstall hook of a derivation
Date: Mon, 06 Dec 2021 05:10:58 +0000
Message-ID: <148383.c986443913@nixpkgs.nixlore.dev>
In-Reply-To: <148383@nixpkgs.nixlore.dev>
References: <148383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148383#issuecomment-986443913
X-GitHub-Login: DiCaius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem appears to be coming from the `gnome-shell` derivation

```bash
$ nix why-depends nixpkgs#gnome.gnome-shell nixpkgs#glibc
error: getting status of '/nix/store/22si406d5jr6vhmhybh7qvhgd3xpf7vb-texlive-mptopdf-57347': No such file or directory
```
