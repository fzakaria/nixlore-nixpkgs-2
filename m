From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: Add Bluetooth
Date: Sun, 30 Aug 2020 17:28:30 +0000
Message-ID: <89461.c683447481@nixpkgs.nixlore.dev>
In-Reply-To: <89461@nixpkgs.nixlore.dev>
References: <89461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89461#issuecomment-683447481
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin: Ideally someone adds a flag to wireshark, but in the meantime you might get away with using `.overrideAttrs` and pass in your non-bluez pcap first in `buildInputs`.
