From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn-GUI fails to connect
Date: Fri, 10 Jun 2022 13:01:52 +0000
Message-ID: <128114.c1152335515@nixpkgs.nixlore.dev>
In-Reply-To: <128114@nixpkgs.nixlore.dev>
References: <128114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128114#issuecomment-1152335515
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get this error in the log files:

This is similar to https://github.com/NixOS/nixpkgs/issues/172831#issuecomment-1140287872. Unfortunately, the best recommendation would be checking if `protonvpn-cli_2` works (this one does not rely on NetworkManager). I do have NetworkManager on my system and have no issue using ProtonVPN at the moment (this on a basic account).

I really don't know what can be done on this case because I'm really not sure of what causes this issue, rather open an issue on the `protonvpn-nm-lib` repo and hope for the best.
