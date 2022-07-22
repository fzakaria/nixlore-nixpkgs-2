From: "jtroo" <jtroo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: init at 1.0.5
Date: Fri, 22 Jul 2022 16:04:57 +0000
Message-ID: <182358.c1192724620@nixpkgs.nixlore.dev>
In-Reply-To: <182358@nixpkgs.nixlore.dev>
References: <182358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182358#issuecomment-1192724620
X-GitHub-Login: jtroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `cmd` should be disabled by default and enabled if desired to ensure safe defaults for users. 

Here's a hypothetical scenario. A less technical user of kanata may ask for help somewhere random or download a kanata configuration from somewhere random. This untrusted config file could have cmd enabled and have a key do a curl command to do a download and then execute malware. The less technical user probably has no need for the cmd feature and may not know that they should have compiled kanata without the cmd feature.
