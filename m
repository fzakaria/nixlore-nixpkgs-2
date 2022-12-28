From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please remove the game assets from Wargus
Date: Wed, 28 Dec 2022 20:13:49 +0000
Message-ID: <208078.c1366893386@nixpkgs.nixlore.dev>
In-Reply-To: <208078@nixpkgs.nixlore.dev>
References: <208078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208078#issuecomment-1366893386
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, `requireFile` would work fine, though we probably want to have that point to the data directory. Which then leads us to having to take into account any possible variations of those assets, if they exist. Not sure.
