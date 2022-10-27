From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hipsparse: init at 2.3.1-5.3.1
Date: Thu, 27 Oct 2022 16:31:50 +0000
Message-ID: <197487.c1293786480@nixpkgs.nixlore.dev>
In-Reply-To: <197487@nixpkgs.nixlore.dev>
References: <197487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197487#issuecomment-1293786480
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For samples and tests, there seems to be some sort of either toolchain mixing or somehow the C++ standard gets reset to something not 14. (It does get set to 11 in clients, but I don't think that's what is causing this...)
