From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: Default to INFO logLevel (upstream default)
Date: Sun, 11 Oct 2020 18:57:46 +0000
Message-ID: <100255.c706751743@nixpkgs.nixlore.dev>
In-Reply-To: <100255@nixpkgs.nixlore.dev>
References: <100255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100255#issuecomment-706751743
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also try adding to `fail2ban` service this variant  - `services.openssh.logLevel = mkDefault "VERBOSE";`
