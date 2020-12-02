From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: State in /var/cache/cups breaks printer functionality after system upgrade
Date: Wed, 02 Dec 2020 11:51:35 +0000
Message-ID: <105475.c737182216@nixpkgs.nixlore.dev>
In-Reply-To: <105475@nixpkgs.nixlore.dev>
References: <105475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105475#issuecomment-737182216
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer i am not sure what the best way to fix is. If you tell me that just deleting the cache dir at every service start is ok or doing something else, i can test that and implement a patch and open a pull request myself.
