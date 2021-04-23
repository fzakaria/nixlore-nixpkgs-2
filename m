From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: add afterservices option
Date: Fri, 23 Apr 2021 12:24:41 +0000
Message-ID: <120024.r643239286@nixpkgs.nixlore.dev>
In-Reply-To: <120024@nixpkgs.nixlore.dev>
References: <120024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120024#pullrequestreview-643239286
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I feel like it is a bit "much" to add an option for every little detail and use documentation to explain to the user they should write `systemd.services.vector.after = [ "loki.service" ];` instead... but if this pattern is very common and useful maybe my opinion is the minority.

Functionally speaking this looks fine, so if you are happy and don't like my suggestion to use documentation instead I would suggest you should merge this instead :+1:
