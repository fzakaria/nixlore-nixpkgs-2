From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: init at 11.1.0
Date: Thu, 29 Apr 2021 07:27:17 +0000
Message-ID: <121115.c829003166@nixpkgs.nixlore.dev>
In-Reply-To: <121115@nixpkgs.nixlore.dev>
References: <121115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121115#issuecomment-829003166
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding it is fine, just please don't bump the default gcc until after the release :). Generally there's a lot of breakages as historically some warnings getting promoted to errors, or similar additional strictness additions. .
