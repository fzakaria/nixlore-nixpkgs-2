From: "kotwys" <kotwys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i18n.inputMethod.fcitx5.enableRimeData: nixpkgs breaks older home-manager releases in an obscure manner
Date: Sat, 15 Apr 2023 08:38:37 +0000
Message-ID: <225932.c1509641647@nixpkgs.nixlore.dev>
In-Reply-To: <225932@nixpkgs.nixlore.dev>
References: <225932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225932#issuecomment-1509641647
X-GitHub-Login: kotwys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem, and in my case, Home Manager turned out to be the cause by some reason (even with empty config). HM flake was pointing to the `release-22.11` branch; switching to the `master` branch fixed the error.
