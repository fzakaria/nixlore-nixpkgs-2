From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Fri, 29 Apr 2022 12:32:04 +0000
Message-ID: <170726.c1113259166@nixpkgs.nixlore.dev>
In-Reply-To: <170726@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#issuecomment-1113259166
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This new versions seems to try to setup a tunnel through network manager. I do use network manager and I have a plus 
account for protonvpn but I cannot get this to work.

Yes, I believe this is true because the newest versions (from both GUI and CLI) now use a library called `protonvpn-nm-lib`, or at least for the CLI version that does not use `openvpn` anymore. Maybe this is the component that is causing conflicts on your case.

Have you had the chance to run `protonvpn-cli --get-logs` to see what is going on?
