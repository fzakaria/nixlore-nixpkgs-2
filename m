From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Fri, 24 Jun 2022 05:08:45 +0000
Message-ID: <178557.r1017986623@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#pullrequestreview-1017986623
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really have to vendor all of these? I'm sure koreader builds fine with any version of most of these dependencies. Using a vendored version has the disadvantage of longer build times and untimely security updates.
