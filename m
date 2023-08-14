From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss: `Schema version is wrong, please upgrade the database.` after upgrade from 20.09 to 21.05
Date: Mon, 14 Aug 2023 20:22:48 +0000
Message-ID: <126374.c1678005659@nixpkgs.nixlore.dev>
In-Reply-To: <126374@nixpkgs.nixlore.dev>
References: <126374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126374#issuecomment-1678005659
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For any completely new systems this still should be enabled, however. So maybe some kind of script that goes in and checks "do we even have a database" and if not runs the script and adds it into the service for every upgrade, and if so prompts for the user to do this themselves?
