From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOs: Can't connect to a WEP network: failure to add network: invalid message format
Date: Fri, 11 Aug 2023 08:50:50 +0000
Message-ID: <177501.c1674409903@nixpkgs.nixlore.dev>
In-Reply-To: <177501@nixpkgs.nixlore.dev>
References: <177501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177501#issuecomment-1674409903
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your network does not support WPA2, I suggest you just turn authentication off, because WEP provides virtually no additional security. WEP could be cracked in less than a minute back in 2005, so it's probably instanteneous on modern hardware.
