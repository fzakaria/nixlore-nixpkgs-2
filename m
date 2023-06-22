From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting XAUTHORITY breaks wrappers
Date: Thu, 22 Jun 2023 11:09:59 +0000
Message-ID: <239054.c1602453887@nixpkgs.nixlore.dev>
In-Reply-To: <239054@nixpkgs.nixlore.dev>
References: <239054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239054#issuecomment-1602453887
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue isn't really that code, it's that we don't forward XAUTHORITY in any special way, it just happens to end up in the right place along with the rest of the home directory on more conventional setups.
