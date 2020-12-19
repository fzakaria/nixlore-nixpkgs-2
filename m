From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash fails to launch AqBanking wizard
Date: Sat, 19 Dec 2020 20:30:26 +0000
Message-ID: <107213.c748521290@nixpkgs.nixlore.dev>
In-Reply-To: <107213@nixpkgs.nixlore.dev>
References: <107213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107213#issuecomment-748521290
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be related to this [upstream bug](https://github.com/flathub/org.gnucash.GnuCash/issues/37) and in my case was resolved by removing the `~/.aqbanking` directory. Closing...
