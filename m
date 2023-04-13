From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Thu, 13 Apr 2023 08:22:40 +0000
Message-ID: <225963.c1506553100@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1506553100
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually not too sure on this. Maybe we should explicitly add libgcc_s where required?
