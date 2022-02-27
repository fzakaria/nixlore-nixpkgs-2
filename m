From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened NixOS profile renders external mouse and keyboard unusable
Date: Sun, 27 Feb 2022 18:19:44 +0000
Message-ID: <161964.c1053637267@nixpkgs.nixlore.dev>
In-Reply-To: <161964@nixpkgs.nixlore.dev>
References: <161964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161964#issuecomment-1053637267
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested with MTP file transfer and USB tethering from phone, which are my main use cases for USB connection.  The former does not need any additional kmod. The latter needs the following:`rndis_host cdc_ether usbnet mii`.
