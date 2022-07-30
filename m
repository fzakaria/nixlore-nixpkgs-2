From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting locale to "eo" causes NixOS to fail to build, citing "unknown keysym 'left_double_quotation_mark'"
Date: Sat, 30 Jul 2022 08:30:18 +0000
Message-ID: <179607.c1200116695@nixpkgs.nixlore.dev>
In-Reply-To: <179607@nixpkgs.nixlore.dev>
References: <179607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179607#issuecomment-1200116695
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gravndal I'm using a French keyboard, having `emdash` as a non-ASCII keysym. Could you please test adding `services.xserver.layout = "fr";`?

By the way, the code above has an IFD, which is not allowed in nixpkgs...
