From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add default for option hostName
Date: Mon, 01 Apr 2024 15:15:18 +0000
Message-ID: <183977.c2029928800@nixpkgs.nixlore.dev>
In-Reply-To: <183977@nixpkgs.nixlore.dev>
References: <183977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183977#issuecomment-2029928800
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would be default value "localhost" for hostName okay?

I'm sorry, I fail to understand the motivation behind that: that's by default the only value in trusted_domains and in the most cases `localhost` isn't what you want there or in your reverse proxy.
