From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss: `Schema version is wrong, please upgrade the database.` after upgrade from 20.09 to 21.05
Date: Wed, 09 Jun 2021 19:53:49 +0000
Message-ID: <126374.c858049087@nixpkgs.nixlore.dev>
In-Reply-To: <126374@nixpkgs.nixlore.dev>
References: <126374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126374#issuecomment-858049087
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem and used the same solution.

We can add this to the startup script but then it would be impossible to downgrade. I don't know what the best option is.

Unrelated, maybe you'd be interested in reviewing  https://github.com/NixOS/nixpkgs/pull/122095
