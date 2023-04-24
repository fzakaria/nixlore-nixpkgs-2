From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: init at 0.7.1.4
Date: Mon, 24 Apr 2023 20:51:23 +0000
Message-ID: <227890.c1520808516@nixpkgs.nixlore.dev>
In-Reply-To: <227890@nixpkgs.nixlore.dev>
References: <227890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227890#issuecomment-1520808516
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the appsettings.json!
It seems that the problem was that I had prepared the settings according to the upstream procedure. (https://github.com/Kareadita/Kavita/blob/develop/API/config/appsettings.json)
The WebUI works fine.

Regarding config, I was considering a patch to accept environment variables.
It seems that the author has not been told why the config dir needs to be changed, but it does not seem to be changed upstream at this time.
https://github.com/Kareadita/Kavita/issues/1515
