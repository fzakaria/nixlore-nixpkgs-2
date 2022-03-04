From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber: config cannot be loaded from /etc
Date: Fri, 04 Mar 2022 08:13:14 +0000
Message-ID: <162729.c1058934741@nixpkgs.nixlore.dev>
In-Reply-To: <162729@nixpkgs.nixlore.dev>
References: <162729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162729#issuecomment-1058934741
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you're correct, and we can just override `sysconfdir` to point to the right place.
