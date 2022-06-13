From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: do not add mail if 'mail = false' is specified
Date: Mon, 13 Jun 2022 02:59:43 +0000
Message-ID: <177106.c1153408658@nixpkgs.nixlore.dev>
In-Reply-To: <177106@nixpkgs.nixlore.dev>
References: <177106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177106#issuecomment-1153408658
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't noticed tests failed: n.mail is not necessarily a bool (it'll often be a string in practice, the destination mail address) so adjusted the fold to work with strings.
