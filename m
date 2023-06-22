From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossia-score: init at 3.1.11
Date: Thu, 22 Jun 2023 19:29:11 +0000
Message-ID: <174802.c1603203674@nixpkgs.nixlore.dev>
In-Reply-To: <174802@nixpkgs.nixlore.dev>
References: <174802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174802#issuecomment-1603203674
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one relevant thing I can tell anyone maintaining this package: score now has migrated to and exclusively uses Qt 6 (ideally 6.5+ due to some relevant fixes that made it in Qt that really improve the video performance) so recipes may need updating
