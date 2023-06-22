From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox gets wrong timezone on NixOS
Date: Thu, 22 Jun 2023 13:18:44 +0000
Message-ID: <238025.c1602626118@nixpkgs.nixlore.dev>
In-Reply-To: <238025@nixpkgs.nixlore.dev>
References: <238025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238025#issuecomment-1602626118
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Set the `TZ = "${config.time.timeZone}";` environment variable

I can just manually set this but knowing that It worked in the previous update my mind just don't allow me to add another line to my config, so for now until they add it in the browser or soemthing I will just launch firefox using `TZ=mytimezone firefox`
