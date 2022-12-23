From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Fri, 23 Dec 2022 20:04:55 +0000
Message-ID: <181013.r1229379344@nixpkgs.nixlore.dev>
In-Reply-To: <181013@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#pullrequestreview-1229379344
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Awesome! Yeah a few of my changes weren't important so all good 👍

The `environment.systemPackages` change is needed, though. Upstream documentation that we link to won't with without it. And as far as I understand proton will drop sessions after 60 days so every 60 days you'll need to run `sudo -u peroxide peroxide-cfg ...`. And of course the first time you run the application. So please add the package back to the system.

Also i had some issues with some systems connecting and forgot to do this but a `logLevel` option of type `enum` would be a nice feature if you're interested in adding.

Thanks so much! Looking good. We'll get this merged real soon.
