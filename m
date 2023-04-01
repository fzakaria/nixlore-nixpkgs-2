From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Journalctl spam with 1/sec 'cupsd[1394]: Expiring subscriptions'
Date: Sat, 01 Apr 2023 21:43:33 +0000
Message-ID: <195090.c1493133495@nixpkgs.nixlore.dev>
In-Reply-To: <195090@nixpkgs.nixlore.dev>
References: <195090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195090#issuecomment-1493133495
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that https://github.com/OpenPrinting/cups/pull/578 doesn't actually fix the problem but rather only suppresses the message. `cupsd` will still wake-up once per second. This bug is tracked as https://github.com/OpenPrinting/cups/issues/604.
