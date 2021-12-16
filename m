From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport 21.11] qcelemental: 0.23.0 -> 0.24.0
Date: Thu, 16 Dec 2021 12:52:34 +0000
Message-ID: <150946.c995788528@nixpkgs.nixlore.dev>
In-Reply-To: <150946@nixpkgs.nixlore.dev>
References: <150946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150946#issuecomment-995788528
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests fail on Darwin now, because they try to access some online resources.
