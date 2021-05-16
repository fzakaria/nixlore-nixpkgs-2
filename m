From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager-qt: NameError: name 'yubikey' is not defined
Date: Sun, 16 May 2021 14:38:11 +0000
Message-ID: <122575.c841826385@nixpkgs.nixlore.dev>
In-Reply-To: <122575@nixpkgs.nixlore.dev>
References: <122575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122575#issuecomment-841826385
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, this is apparently caused by 1072da3e3ee2c7ec863aab18c79f5e29aa241065 which upgraded yubikey-manager from 3.1.2 to 4.x whereas yubikey-manager-qt actually depends on 3.1 since 4.x changed the API in a non backward compatible way. (FYI, @veehaitch )
