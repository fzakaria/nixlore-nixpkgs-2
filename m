From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Thu, 25 Jun 2020 08:26:50 +0000
Message-ID: <91238.c649365759@nixpkgs.nixlore.dev>
In-Reply-To: <91238@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#issuecomment-649365759
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a check for "!", "!!" and "*" in the assertion and the warning as you requested.
I also added another assertion for avoiding ":"s in the password hash, since these are guaranteed to break havoc.
The main concerns should be answered.
