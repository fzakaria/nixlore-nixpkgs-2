From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpufetch: init at 0.94
Date: Mon, 05 Apr 2021 21:20:32 +0000
Message-ID: <118411.c813657375@nixpkgs.nixlore.dev>
In-Reply-To: <118411@nixpkgs.nixlore.dev>
References: <118411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118411#issuecomment-813657375
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't get the program installed. Maybe there is some caching going on.

Please add `runHook preInstall` and `runHook postInstall` again.
