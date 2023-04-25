From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-wifi-hotspot: asks for password too many times
Date: Tue, 25 Apr 2023 21:36:19 +0000
Message-ID: <228120.c1522452771@nixpkgs.nixlore.dev>
In-Reply-To: <228120@nixpkgs.nixlore.dev>
References: <228120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228120#issuecomment-1522452771
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, again it's linux-wifi-hotspot assuming it's located in /usr/bin 
https://github.com/lakinduakash/linux-wifi-hotspot/blob/aabe18aa57f8fcd88205a9b23cb3f634623b2104/src/scripts/policies/polkit.policy#L16 
https://github.com/lakinduakash/linux-wifi-hotspot/blob/aabe18aa57f8fcd88205a9b23cb3f634623b2104/src/scripts/policies/polkit.policy#L30
