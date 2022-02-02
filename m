From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Steam] Dota fails to launch after Jan 31 update
Date: Wed, 02 Feb 2022 14:57:47 +0000
Message-ID: <157614.c1028024793@nixpkgs.nixlore.dev>
In-Reply-To: <157614@nixpkgs.nixlore.dev>
References: <157614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157614#issuecomment-1028024793
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[For context, please read this first.](https://github.com/ValveSoftware/Dota-2/issues/2018#issuecomment-1027926586) I did some testing (I double checked once) and I arrived at the following results:

|                        | With Steam Linux Runtime | Without Steam Linux Runtime |
|------------------------|--------------------------|-----------------------------|
| NixOS Floating Point   | Works                    | Works                       |
| NixOS Dota 2           | libpangoft error         | Works                       |
| Flatpak Floating Point | Works                    | Works                       |
| Flatpak Dota 2         | Works                    | Works                       |
