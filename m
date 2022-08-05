From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfshttpclient is broken on master
Date: Fri, 05 Aug 2022 21:22:29 +0000
Message-ID: <185294.c1206882036@nixpkgs.nixlore.dev>
In-Reply-To: <185294@nixpkgs.nixlore.dev>
References: <185294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185294#issuecomment-1206882036
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luflosi I see, thank you for the insights ; I was packaging `web3.py` which seems to rely on it (https://github.com/ethereum/web3.py/blob/master/setup.py#L85), do you know if they actually do not use it at all?
