From: "skeleten" <skeleten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Sat, 14 Aug 2021 11:54:26 +0000
Message-ID: <133901.c898884649@nixpkgs.nixlore.dev>
In-Reply-To: <133901@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#issuecomment-898884649
X-GitHub-Login: skeleten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
thanks a lot for your feedback. I've changed the packet to `adoptopenjdk-jre-hotspot-bin-15` and removed it from the `PATH`.
These changes did not seem to have any affect on the execution of these binaries and I agree these changes clean up the service a bit :)
I've squashed these changes into the previous commit for a cleaner history.
Edit: i have however not found a cleaner way to generate the `defaultText` values =/
