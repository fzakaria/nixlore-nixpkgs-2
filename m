From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: timeshift (System restore tool for Linux)
Date: Thu, 04 Jun 2020 17:57:37 +0000
Message-ID: <89348.c639011954@nixpkgs.nixlore.dev>
In-Reply-To: <89348@nixpkgs.nixlore.dev>
References: <89348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89348#issuecomment-639011954
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, what is the Nixy way to deal with the trouble if something similar (something fills up the disk space suddenly) happen to a NixOS installation?

Delete older generations, run garbage collection and optimise the store. Preferably in that order.
