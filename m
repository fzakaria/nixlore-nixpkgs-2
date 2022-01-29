From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad: init at 2022.1
Date: Sat, 29 Jan 2022 00:30:21 +0000
Message-ID: <157207.c1024768579@nixpkgs.nixlore.dev>
In-Reply-To: <157207@nixpkgs.nixlore.dev>
References: <157207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157207#issuecomment-1024768579
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Unable to dig into the eval error right now (likely because of the scope, I'd be willing to bet).~~ lol it was because of the `dbus_daemon` alias + using `cargoLock.lockFile`.

However, here's proof of it running on my aarch64 machine:

![image](https://user-images.githubusercontent.com/28582702/151639016-fab434a9-e14e-443d-a104-5ba975ef60e8.png)
