From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber: Failed to set scheduler settings
Date: Mon, 11 Apr 2022 13:48:32 +0000
Message-ID: <168276.c1095076277@nixpkgs.nixlore.dev>
In-Reply-To: <168276@nixpkgs.nixlore.dev>
References: <168276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168276#issuecomment-1095076277
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not really a problem, but if you're doing pro audio, you may want to also enable rtkit, to allow Wireplumber (and Pipewire itself) to acquire hard realtime priority.
