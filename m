From: "abueide" <abueide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portunus doesn't just listen on localhost in NixOS
Date: Sat, 27 Jul 2024 20:27:28 +0000
Message-ID: <221678.c2254246376@nixpkgs.nixlore.dev>
In-Reply-To: <221678@nixpkgs.nixlore.dev>
References: <221678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221678#issuecomment-2254246376
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it bad practice to have a central nginx server that handles tls traffic? Right now it seems I need to have nginx listening on the local portunus machine and forward the traffic from my central tls termination proxy. Is double layer nginx the best way to go here? is there a way to allow portunus to listen on its LAN interface instead of just localhost?
