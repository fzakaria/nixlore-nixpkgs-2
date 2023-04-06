From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss: `Schema version is wrong, please upgrade the database.` after upgrade from 20.09 to 21.05
Date: Thu, 06 Apr 2023 21:34:47 +0000
Message-ID: <126374.c1499655644@nixpkgs.nixlore.dev>
In-Reply-To: <126374@nixpkgs.nixlore.dev>
References: <126374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126374#issuecomment-1499655644
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes, we just ran into this on a brand-new install on 22.11. Suggestion: have an option under the services.tt-rss API to add it to the startup script, have that option disabled by default, and give a thorough explanation that existing installs may be impossible to downgrade if enabled?
