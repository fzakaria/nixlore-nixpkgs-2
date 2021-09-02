From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow third-party restarts
Date: Thu, 02 Sep 2021 10:00:46 +0000
Message-ID: <136443.c911482285@nixpkgs.nixlore.dev>
In-Reply-To: <136443@nixpkgs.nixlore.dev>
References: <136443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136443#issuecomment-911482285
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea. It introduces another assumption on how that script works, and once other services and their activation scripts make use of this, it'll be very hard to stop doing that.
