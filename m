From: "jtcoolen" <jtcoolen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli-ng: 2.2.2 -> 2.2.4
Date: Tue, 23 Jun 2020 07:47:28 +0000
Message-ID: <91328.c647972000@nixpkgs.nixlore.dev>
In-Reply-To: <91328@nixpkgs.nixlore.dev>
References: <91328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91328#issuecomment-647972000
X-GitHub-Login: jtcoolen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. In order to get the new hash, you can change a character in the hash and rebuild the package. Then you'll find the expected hash in the stack trace once the rebuild failed.
